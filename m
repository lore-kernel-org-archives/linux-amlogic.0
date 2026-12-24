Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B89C606A339
	for <linux-amlogic@archiver.kernel.org>; Thu, 24 Dec 2026 06:40:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=QCf44Mnw;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gZKpRIIB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:
	Message-Id:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=NXvrBqJHXHvbBfFAkj/NmBfMPOMHQcV/eNBEPWeoujg=; b=QCf44MnwwheU6EH3UrHJRR+tfl
	DLYLKx2TINZ/FiUGqQgTU0wZzPxCJd6GrPc9Y4yoLkMDKJlZzO6yzWlfnl+2F72yFSduZpi+qrdr7
	96yFNMLGXhs/iYxtxfyqZFcGDizXI+om8F80KeXxSyI/ViTjEuulud3w0fkilAGlug3SqQaCNTxsB
	KYaYnKQ+UOjeidO4osKkhL6Rp76zGRoiBIrF6p8x45OWp1N0PvDgQlJUSi8LJGQn4uqFs/ohOGgw0
	pyU7jjr0/PpRHr0xzdX2V+N9+cQqMCsIEcPKbLsevDe51ZLfkY2TE/eJ3b6P9D5dK2YhU3c2vi77L
	LYhIHrzg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgcUz-0000000Ea0V-1se6;
	Thu, 24 Dec 2026 06:40:25 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgcUv-0000000EZzV-30pw
	for linux-amlogic@lists.infradead.org;
	Thu, 24 Dec 2026 06:40:21 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 307A2418FB;
	Thu, 24 Dec 2026 06:40:21 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798094421;
	b=3LgP1u7K0m5fIXGblOdbmDUsuSuNlTbAGxObibtUKLVbal9BV8jrvNU3ZmF37eAp5oh7
	 Y4MR1Zdr0w09zuTsHn+qqa/bPyKZJLr1YmhcvkNtLhVUesO391+pJmgdbNw4i5Jxz4o3H
	 mxfuXJZuVCsyRKjYY6fWJaQvR9rywE5speFlRE65lJO5qu2F1bwufnCdvscgS+/rIZmhF
	 yTuWhfT7YDq1+qmMFIf7E+jYyIdpTgnjPSVPXuvDOux/41QegKS9A5tOshp62dqMzTQqY
	 1f9WJpNUuo8qadqG6dgRFl23x9S1CoiYy2m3okTiIrVsie+7jkk/+I9IhORVti34Jig==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798094421;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=1lZFvUPe6h4pc/LPa0lFM4vmVNcGLCX38K1/1vcF6us=;
	b=s16de0ninanY9cxz04X4Uf3KcHAR6E7bDnFTEHw2TEXyzRAmMQXHsrKkEqMAqR8p22sR
	 ybeXHzokawlOAT4D038ttMYnPaASFhHV7+zomZ96Vsf0wGJ9cZTNXqzFzFVHSFREFEoYi
	 ZkNPkelwnk3RlJqbJ3P7FQzBWA7iUDg+8zOM5UDIkWQ0EnTZV53/GdZ7ik1yxXTglM2CX
	 GIlQxMWlpmlMYsaV0fmtF3EBxA6oeP53FxrmmhrTrDKHT6Ev2zGRiT4z79tPToP91kWT8
	 CvkLc2l5tnJSLOFGuxvPL0YzqUjoY8itFmtqDRYuVxsO6bbRn+izkY3MmMfshx7M1iw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 710631F000DB;
	Thu, 24 Dec 2026 06:40:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798094421;
	bh=1lZFvUPe6h4pc/LPa0lFM4vmVNcGLCX38K1/1vcF6us=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=gZKpRIIBSC9UvCfSelYAf/YshJh4/prFRWkcfhp/zLM+reaWwKp9n8TUooXoNurSD
	 YajS8k6uOSvav5UPirYOYFSXdXcAOa1GmQzpdmKdXTAiiMge5TjTvcn0JYYha92JVP
	 ti5GY0V89iuStK3P97Aj4kp16Iq0CEcX4qVtLLxv50RDhCIvfrMYrus0+AOcjXoQf0
	 MVWJHKq/8X302r04Mbi5RWf/LLKdwfbVNH0k4p3A9tQuMuHj83+WXtOML2Ih2d3Cs2
	 BAb1vTIt3Ca8Qbo/i541jBc+w1CoqYnWNY3YrD9RbgM2esCc1gbGRmUY2mZjpugCb5
	 8FzYrYa1AIJ1A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 01313573B9;
	Thu, 24 Dec 2026 06:40:20 +0000 (UTC)
From: Xianwei Zhao via B4 Relay <devnull+xianwei.zhao.amlogic.com@kernel.org>
Date: Thu, 24 Dec 2026 06:40:06 +0000
Subject: [PATCH v8 2/2] thermal: amlogic: Add support for A9 thermal
 controller
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261224-a9-thermal-v8-2-a29f54d8c6b9@amlogic.com>
References: <20261224-a9-thermal-v8-0-a29f54d8c6b9@amlogic.com>
In-Reply-To: <20261224-a9-thermal-v8-0-a29f54d8c6b9@amlogic.com>
To: Guillaume La Roque <glaroque@baylibre.com>, 
 "Rafael J. Wysocki" <rafael@kernel.org>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>, 
 Lukasz Luba <lukasz.luba@arm.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-pm@vger.kernel.org, linux-amlogic@lists.infradead.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Xianwei Zhao <xianwei.zhao@amlogic.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798094415; l=6525;
 i=xianwei.zhao@amlogic.com; s=20251216; h=from:subject:message-id;
 bh=44MX01c5BFnq0OyRQehzLUyLoBSKvHnPYIzdRx9M2Es=;
 b=4G12PZvjx0ahVz+S7yXjTZrtfmn+yY5tcLBFnEBQ77+iFs0w3ZrUFhNcmHMO0UL18kZaBB+Dt
 LiNyWTcQPBKCkzuCzXfjAZaJzblrAyBROihLEtxp+kz5j/sI0j5o8ZK
X-Developer-Key: i=xianwei.zhao@amlogic.com; a=ed25519;
 pk=dWwxtWCxC6FHRurOmxEtr34SuBYU+WJowV/ZmRJ7H+k=
X-Endpoint-Received: by B4 Relay for xianwei.zhao@amlogic.com/20251216 with
 auth_id=578
X-Original-From: Xianwei Zhao <xianwei.zhao@amlogic.com>
X-BeenThere: linux-amlogic@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-amlogic.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-amlogic/>
List-Post: <mailto:linux-amlogic@lists.infradead.org>
List-Help: <mailto:linux-amlogic-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-amlogic>,
 <mailto:linux-amlogic-request@lists.infradead.org?subject=subscribe>
Reply-To: xianwei.zhao@amlogic.com
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "linux-amlogic" <linux-amlogic-bounces@lists.infradead.org>
X-Spam-Status: No, score=-18.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Xianwei Zhao <xianwei.zhao@amlogic.com>

Add support for the Amlogic A9 thermal controller.

The A9 thermal controller uses different calibration parameters, requires
separate core and bus clocks, and supports a hardware over-temperature
reset mechanism, and restore the hardware reset configuration after resume.

Signed-off-by: Xianwei Zhao <xianwei.zhao@amlogic.com>
---
 drivers/thermal/amlogic_thermal.c | 94 +++++++++++++++++++++++++++++++++++++++
 1 file changed, 94 insertions(+)

diff --git a/drivers/thermal/amlogic_thermal.c b/drivers/thermal/amlogic_thermal.c
index 8971c5304e5d..c47082506c81 100644
--- a/drivers/thermal/amlogic_thermal.c
+++ b/drivers/thermal/amlogic_thermal.c
@@ -45,6 +45,17 @@
 		 TSENSOR_CFG_REG1_DEM_EN |	\
 		 TSENSOR_CFG_REG1_CH_SEL)
 
+#define TSENSOR_CFG_REG2			0x8
+	#define TSENSOR_CFG_REG2_HITEMP_EN	BIT(31)
+	#define TSENSOR_CFG_REG2_REBOOT_EN	BIT(30)
+	#define TSENSOR_CFG_REG2_REBOOT_CODE	GENMASK(15, 4)
+	#define TSENSOR_CFG_REG2_REBOOT_TIME	GENMASK(23, 16)
+	#define TSENSOR_CFG_REG2_ENABLE		\
+		(TSENSOR_CFG_REG2_HITEMP_EN |	\
+		 TSENSOR_CFG_REG2_REBOOT_EN)
+
+#define TSENSOR_REBOOT_TIME_MAX		FIELD_PREP(TSENSOR_CFG_REG2_REBOOT_TIME, 0xff)
+
 #define TSENSOR_STAT0			0x40
 
 #define TSENSOR_STAT9			0x64
@@ -85,6 +96,7 @@ struct amlogic_thermal_soc_calib_data {
  * @u_efuse_off: register offset to read fused calibration value
  * @calibration_parameters: calibration parameters structure pointer
  * @regmap_config: regmap config for the device
+ * @reset_temp: the hardware-controlled reset temperature value
  * @use_sm: read data from secure monitor instead of efuse
  * This structure is required for configuration of amlogic thermal driver.
  */
@@ -92,6 +104,7 @@ struct amlogic_thermal_data {
 	int u_efuse_off;
 	const struct amlogic_thermal_soc_calib_data *calibration_parameters;
 	const struct regmap_config *regmap_config;
+	u32 reset_temp;
 	bool use_sm;
 };
 
@@ -104,6 +117,7 @@ struct amlogic_thermal {
 	int num_clks;
 	struct thermal_zone_device *tzd;
 	u32 trim_info;
+	u32 reset_temp_code;
 	struct meson_sm_firmware *sm_fw;
 	u32 tsensor_id;
 };
@@ -139,6 +153,60 @@ static int amlogic_thermal_code_to_millicelsius(struct amlogic_thermal *pdata,
 	return temp;
 }
 
+/*
+ * Calculate a temperature code from a temperature value .
+ * The unit of the temperature is degree milliCelsius.
+ */
+static u32 amlogic_thermal_millicelsius_to_code(struct amlogic_thermal *pdata)
+{
+	const struct amlogic_thermal_soc_calib_data *param =
+					pdata->data->calibration_parameters;
+	int millicelsius = pdata->data->reset_temp;
+
+	s64 factor, uptat, uefuse, temp_code;
+
+	uefuse = pdata->trim_info & TSENSOR_TRIM_SIGN_MASK ?
+			~(pdata->trim_info & TSENSOR_TRIM_TEMP_MASK) + 1 :
+			(pdata->trim_info & TSENSOR_TRIM_TEMP_MASK);
+
+	factor = param->B + div_s64(millicelsius, 100);
+	factor = BIT(16) * factor;
+	factor = div_s64(factor, param->A);
+	factor = factor - uefuse;
+
+	uptat = param->n * factor;
+	uptat = div_s64(uptat, BIT(16));
+	uptat = param->m - uptat;
+
+	factor = factor * 100;
+	if (uptat <= 0)
+		return TSENSOR_TEMP_MASK;
+
+	factor = div_s64(factor, uptat);
+
+	/* Clamp negative values before extracting the temperature code. */
+	factor = max_t(s64, factor, 0);
+
+	temp_code = (factor >> TSENSOR_CALIB_SHIFT) + TSENSOR_CALIB_OFFSET;
+
+	if (temp_code > TSENSOR_TEMP_MASK)
+		return TSENSOR_TEMP_MASK;
+
+	return temp_code;
+}
+
+static void amlogic_tsensor_setup_hw_reset(struct amlogic_thermal *data)
+{
+	regmap_update_bits(data->regmap, TSENSOR_CFG_REG2,
+			   TSENSOR_CFG_REG2_ENABLE, 0);
+	regmap_update_bits(data->regmap, TSENSOR_CFG_REG2, TSENSOR_CFG_REG2_REBOOT_CODE,
+			   data->reset_temp_code << TSENSOR_CALIB_SHIFT);
+	regmap_update_bits(data->regmap, TSENSOR_CFG_REG2, TSENSOR_CFG_REG2_REBOOT_TIME,
+			   TSENSOR_REBOOT_TIME_MAX);
+	regmap_update_bits(data->regmap, TSENSOR_CFG_REG2,
+			   TSENSOR_CFG_REG2_ENABLE, TSENSOR_CFG_REG2_ENABLE);
+}
+
 static int amlogic_thermal_enable(struct amlogic_thermal *data)
 {
 	int ret;
@@ -146,6 +214,8 @@ static int amlogic_thermal_enable(struct amlogic_thermal *data)
 	ret = clk_bulk_prepare_enable(data->num_clks, data->clks);
 	if (ret)
 		return ret;
+	if (!data->data->reset_temp)
+		amlogic_tsensor_setup_hw_reset(data);
 
 	regmap_update_bits(data->regmap, TSENSOR_CFG_REG1,
 			   TSENSOR_CFG_REG1_ENABLE, TSENSOR_CFG_REG1_ENABLE);
@@ -155,6 +225,9 @@ static int amlogic_thermal_enable(struct amlogic_thermal *data)
 
 static void amlogic_thermal_disable(struct amlogic_thermal *data)
 {
+	if (!data->data->reset_temp)
+		regmap_update_bits(data->regmap, TSENSOR_CFG_REG2,
+				   TSENSOR_CFG_REG2_ENABLE, 0);
 	regmap_update_bits(data->regmap, TSENSOR_CFG_REG1,
 			   TSENSOR_CFG_REG1_ENABLE, 0);
 	clk_bulk_disable_unprepare(data->num_clks, data->clks);
@@ -260,6 +333,13 @@ static const struct amlogic_thermal_soc_calib_data amlogic_thermal_g12a = {
 	.n = 324,
 };
 
+static const struct amlogic_thermal_soc_calib_data amlogic_thermal_a9 = {
+	.A = 9164,
+	.B = 2747,
+	.m = 370,
+	.n = 270,
+};
+
 static const struct amlogic_thermal_data amlogic_thermal_g12a_cpu_param = {
 	.u_efuse_off = 0x128,
 	.calibration_parameters = &amlogic_thermal_g12a,
@@ -278,6 +358,13 @@ static const struct amlogic_thermal_data amlogic_thermal_a1_cpu_param = {
 	.regmap_config = &amlogic_thermal_regmap_config_g12a,
 };
 
+static const struct amlogic_thermal_data amlogic_thermal_a9_param = {
+	.use_sm			= true,
+	.calibration_parameters	= &amlogic_thermal_a9,
+	.regmap_config		= &amlogic_thermal_regmap_config_g12a,
+	.reset_temp		= 110000,
+};
+
 static const struct amlogic_thermal_data amlogic_thermal_t7_param = {
 	.use_sm			= true,
 	.calibration_parameters	= &amlogic_thermal_g12a,
@@ -297,6 +384,10 @@ static const struct of_device_id of_amlogic_thermal_match[] = {
 		.compatible = "amlogic,a1-cpu-thermal",
 		.data = &amlogic_thermal_a1_cpu_param,
 	},
+	{
+		.compatible = "amlogic,a9-thermal",
+		.data = &amlogic_thermal_a9_param,
+	},
 	{
 		.compatible = "amlogic,t7-thermal",
 		.data = &amlogic_thermal_t7_param,
@@ -341,6 +432,9 @@ static int amlogic_thermal_probe(struct platform_device *pdev)
 	if (ret)
 		return ret;
 
+	if (pdata->data->reset_temp)
+		pdata->reset_temp_code = amlogic_thermal_millicelsius_to_code(pdata);
+
 	ret = amlogic_thermal_enable(pdata);
 	if (ret)
 		return ret;

-- 
2.52.0



_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic
