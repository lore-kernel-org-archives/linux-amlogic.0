Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 569E2606A32F
	for <linux-amlogic@archiver.kernel.org>; Fri, 11 Dec 2026 03:23:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=q+G5/Rn4;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BAHq1+b1
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:
	Message-Id:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=it9HGagXO5CHOBcwkImbn1Ox9T2MVkBruc2vsdAptMw=; b=q+G5/Rn4BfCFjlibtNz0nMGVzw
	LLohGo/OtQ2h2OLg5XNitTzpyg5rZ1rzQquYCwfpaFEGvERdsBnpy+FHpV6B3Wex9vQ4tw64y2LDA
	wDSLlF07MjQnQISisTF78QPt9HsyR41icZ2XKkAhrUAKHiz53jmuJlbI1oC06wwuBYWMYpMLdtRTH
	z8LhKs8a0+3lvptpxp7wknqyj76wS8m8WC0dTLQk9lP1OY/ykLtlgMOPQtopGN+wMCiLwl5+sWg0d
	92XizKWnHxrzSYAk5bCCQSiky0bdznXYcjbqetjUXi21lpCCbNh1gNM7RIeHswjnJDNn1gbYUj1kV
	lbmqANCg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbrEZ-0000000HBDE-21R4;
	Fri, 11 Dec 2026 03:23:47 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbrEY-0000000HBCv-1t2C
	for linux-amlogic@lists.infradead.org;
	Fri, 11 Dec 2026 03:23:46 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id E30AC444CD;
	Fri, 11 Dec 2026 03:23:45 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796959425;
	b=2PUlLARqzvj4LajyebOutbVkbEMwgpPSd4vWxMufvxUkSWZ8LiS6Xc/9M0gLQVx8jgCC
	 nTPt7692gCWym+lENTSe3kkDnwWMSsFLqngtuBkS57M29XiVkkv1Muq+n40QjsZKnbEXo
	 vMlCSgvswBjQNGnfHmOv5PngXq/XeY+buHV6nP43B8dOOxSK7xoqo4qkJ33JPqK/B0OsZ
	 SJCIzRLtg0AM6qL7xBD9r7CKYHEUcXt0BZsgyDFdICSpvccNAoWCi+drdskPZmB+11tiE
	 00Wak+EnlK0uS6Gj+kI8OeLoOEnG3e2GvSWyZ+W0yom/RRNeTw0s9/AXKpjVNRaTOCA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796959425;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=zhqVKW78IsVSo/xxxITMweMjOylvGKZBxUx2VVamPk0=;
	b=yWsejbbMcBIjmuwPBxMLCtV+5oZMig1Pa3iTE2IYXvshi43KKrofNu1EBTl0VhX0t2uH
	 eEhMJyE8CWfNSBhi0mtACd06ezc5DlZu/XI5fmFskvL3/tQOvVhEScXGBAjr9CUAEtVk2
	 4bYm+9yv0zuUzoCudEttp9wUWpz8WuHW2W15U8gCZj04Z47kPhCKmHbzSiQcxinzEkSfM
	 omRXmBZXlxw7IfuJl0+3T8eWX9x23t5mYCmZNAbRGzsxK6J+hjnLA5c9J5SkUB8afCQsa
	 6PiMW1Ad/3fg1v3KJmh+BJWhWR5rtmhUBzLtn2Ookn2+6ksx46V9ED/e1YBlqDG0RJQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 24C6D1F0093B;
	Fri, 11 Dec 2026 03:23:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796959425;
	bh=zhqVKW78IsVSo/xxxITMweMjOylvGKZBxUx2VVamPk0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=BAHq1+b1Obkv/p1okenag0If7/Qpf4ycvgqTEAe47K8K6bqWdqQUrbLV0nT1lPCdC
	 9nnao0gwgzWvj3UQld/m9p9PQof442jnSaMpnnyxnU6BOqbO/beG+1FUEnETVs9Odp
	 /Nj1QsjjMK3JSFf5KiJ2kK2sMY2eFOm96En2XV8ZmK6vQo8ehJ+fmXqPQUmvSYeA9H
	 S7A9tmRwAOWbtbxXghwrrT4ofdxCaAymRN0VTK8XV751nKj7+/Au+tA/BxaXGRojsv
	 0XcnGTTIp5Nzyiz3PYYjAeNsFjGxlxz8hPlDLEi5hoCsAyL6rZ1racv1nBJDD14JZ+
	 jA4OuHrID6Qpg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 9D49D52477;
	Fri, 11 Dec 2026 03:23:44 +0000 (UTC)
From: Xianwei Zhao via B4 Relay <devnull+xianwei.zhao.amlogic.com@kernel.org>
Date: Fri, 11 Dec 2026 03:23:31 +0000
Subject: [PATCH v14 1/2] dt-bindings: i2c: add Amlogic A9 I2C controller
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261211-a9-i2c-v14-1-bcb1047581a3@amlogic.com>
References: <20261211-a9-i2c-v14-0-bcb1047581a3@amlogic.com>
In-Reply-To: <20261211-a9-i2c-v14-0-bcb1047581a3@amlogic.com>
To: Junyi Zhao <junyi.zhao@amlogic.com>, Andi Shyti <andi.shyti@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Xianwei Zhao <xianwei.zhaol@amlogic.com>
Cc: Junyi Zhao <junyi.zhaol@amlogic.com>, 
 Markus Elfring <Markus.Elfring@web.de>, linux-i2c@vger.kernel.org, 
 linux-amlogic@lists.infradead.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Xianwei Zhao <xianwei.zhao@amlogic.com>, 
 Conor Dooley <conor.dooley@microchip.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796959422; l=1771;
 i=xianwei.zhao@amlogic.com; s=20251216; h=from:subject:message-id;
 bh=esNib6Pd+qDIMo/qiM5L3Tv0lFF6FFp/SPxb1xx3C/8=;
 b=9XKJxngv2DOzB5zWNVilWo9MkiRMMjrDMBnot8W4T3K0/sPH17Wnog8aPrmpSTSig4VkaHbu9
 H25ymPUemKvAiQwG27qejJNOktBxPPHrQjHoCFiYXqvVA6ICbmFdsLK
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
X-Spam-Status: No, score=-17.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Xianwei Zhao <xianwei.zhao@amlogic.com>

Add a Devicetree binding for the I2C controller found on the
Amlogic A9 SoC.

Acked-by: Conor Dooley <conor.dooley@microchip.com>
Signed-off-by: Xianwei Zhao <xianwei.zhao@amlogic.com>
---
 .../devicetree/bindings/i2c/amlogic,a9-i2c.yaml    | 56 ++++++++++++++++++++++
 1 file changed, 56 insertions(+)

diff --git a/Documentation/devicetree/bindings/i2c/amlogic,a9-i2c.yaml b/Documentation/devicetree/bindings/i2c/amlogic,a9-i2c.yaml
new file mode 100644
index 000000000000..e9a4f188aa6d
--- /dev/null
+++ b/Documentation/devicetree/bindings/i2c/amlogic,a9-i2c.yaml
@@ -0,0 +1,56 @@
+# SPDX-License-Identifier: (GPL-2.0 OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/i2c/amlogic,a9-i2c.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Amlogic A9 I2C Controller
+
+maintainers:
+  - Xianwei Zhao <xianwei.zhao@amlogic.com>
+  - Junyi Zhao <junyi.zhao@amlogic.com>
+
+allOf:
+  - $ref: /schemas/i2c/i2c-controller.yaml#
+
+properties:
+  compatible:
+    const: amlogic,a9-i2c
+
+  reg:
+    maxItems: 1
+
+  interrupts:
+    maxItems: 1
+
+  clocks:
+    maxItems: 1
+
+  dmas:
+    items:
+      - description: DMA controller phandle and request line for RX
+      - description: DMA controller phandle and request line for TX
+
+  dma-names:
+    items:
+      - const: rx
+      - const: tx
+
+required:
+  - compatible
+  - reg
+  - interrupts
+  - clocks
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    i2c@3a4400 {
+        compatible = "amlogic,a9-i2c";
+        reg = <0x3a4400 0x3c>;
+        interrupts = <0 164 4>;
+        clocks = <&clkc_periphs 11>;
+        #address-cells = <1>;
+        #size-cells = <0>;
+    };

-- 
2.52.0



_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic
