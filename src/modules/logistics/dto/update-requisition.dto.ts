import { Type } from 'class-transformer';
import {
  IsArray,
  IsEnum,
  IsInt,
  IsNotEmpty,
  IsOptional,
  IsString,
  Min,
  ValidateNested,
} from 'class-validator';
import { RequisitionStatus } from '../../../../generated/prisma/enums.js';

const editableRequisitionStatuses = [
  RequisitionStatus.APPROVED,
  RequisitionStatus.PARTIAL,
  RequisitionStatus.REJECTED,
  RequisitionStatus.SHIPPED,
  RequisitionStatus.COMPLETED,
  RequisitionStatus.CANCELLED,
];

export class UpdateRequisitionItemDto {
  @IsString()
  requisition_item_id!: string;

  @IsString()
  @IsNotEmpty()
  stock_batch_id!: string;

  @IsInt()
  @Min(1)
  quantity_approved!: number;
}

export class UpdateRequisitionDto {
  @IsEnum(editableRequisitionStatuses, {
    message:
      'Status tujuan harus APPROVED, PARTIAL, REJECTED, SHIPPED, COMPLETED, atau CANCELLED',
  })
  status!: RequisitionStatus;

  @IsOptional()
  @IsString()
  @IsNotEmpty()
  from_warehouse_id?: string;

  @IsOptional()
  @IsString()
  @IsNotEmpty()
  to_warehouse_id?: string;

  @IsOptional()
  @IsArray()
  @ValidateNested({ each: true })
  @Type(() => UpdateRequisitionItemDto)
  items?: UpdateRequisitionItemDto[];
}
