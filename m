Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A79A0606A321
	for <linux-amlogic@archiver.kernel.org>; Wed, 16 Dec 2026 11:16:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=DKD8KI1E;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=QvnO8owQ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=+Ra3uqAQZrn0ciQ2sd2QEClSNPE6ZtpCorLQnouwUPU=; b=DKD8KI1EbL2cNIBbWJ+8Ye5P5W
	P0Vwvqv4StKKiULWF1feNdbsXps2Ik0E1oQF/cQMk7aFZ5kL4GALOkEovJ0XxF5tnTtyOWN1/DvZU
	PXzIRVprZ8k2pnHx848eW18WaL93Qn2O5tanovwP6aXpn9PzuTckh+AfAXesNIp8DfdE2I52YdCjo
	rl+imCv+qIqpqit++slT7lc2AXQfrV2Ds2I4FFyNr5qHMbCF4WBZ5gkEzB99qMrRtt9fTao47bjSy
	+HmAwqpV34k03gRSbExn46rNDLHuhhTnlDg4SOj+eBp195PS1zTn2DYMbaU0Yjaatceckm69Zqb2Q
	q60oaJpg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdn00-0000000DWlW-1Hrb;
	Wed, 16 Dec 2026 11:16:44 +0000
Received: from mail-wr1-x429.google.com ([2a00:1450:4864:20::429])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdmzp-0000000DWZX-0uca
	for linux-amlogic@lists.infradead.org;
	Wed, 16 Dec 2026 11:16:36 +0000
Received: by mail-wr1-x429.google.com with SMTP id ffacd0b85a97d-4a357b1c649so1326281f8f.3
        for <linux-amlogic@lists.infradead.org>; Wed, 16 Dec 2026 03:16:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797419791; x=1798024591; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZCteh3DscuwZOkM73ubzyjSu9sqgdgCwW8wGjzTV5AM=;
        b=QvnO8owQqqXMwkNM1SsYTowbhs5gKHTkxs/WGWZ8vL9gm+BXiZAS1hT0daFSwb2gY5
         XR9bQPr+mcdJYaOgAmWZHnYOJRnv+vlY2q/Uu280fmR/dCOplNlht+xpWG0LGMSKlz9c
         pVsigvK2y6Zu7bJVvC+5rcGcuHDpHElmu2zeDJ/b+W9GXRHu/Af/kvguLNXbq1oFW81k
         wi7YJkZnF7jiwRrzoChPsT5X9QFTda1fwXMlqWIJyjMdS1uMYZ4oYFR2G02ORASWj7h6
         zBkb6AQLSrGstRmqcbztXJgdOGDHEt2knuChhr6T5TaLgaKRrtKt063bmzp4o263O8cG
         0mrg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797419791; x=1798024591;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZCteh3DscuwZOkM73ubzyjSu9sqgdgCwW8wGjzTV5AM=;
        b=qZh/+CnUZpwgJSJKrpgnEt4NZ1XLXo8HPgQEhbpS3zsbgaSqA6wvYpWB4ayXB/jZlY
         o1H+cJQqWu4R6j7EwP0AEPW/EdxOEBXNaZgnuGFHNfCwGyMLhHUzM/LQbTJ1iVQZGxl/
         8nluPdxiL2A9SZ7+jhZk7Ql2Ar72zeec6xDrD0ODTmGy8gG1zRj3ymoN/efuoo8fJMYz
         vXpZcfd7kbn3H1mhF5Tw4MadRAsaWkPxfW3SBooYEXfeitaKWQMHe5iXqCoY+UW6wQKX
         w1wTmLDqCwcCVdpcnkon8o4dS+dCfyy7JK5HBaigHTtvOhWdNCJ5uqZHUENu/M4/FxfM
         evEA==
X-Forwarded-Encrypted: i=1; AL+hErGqG291/jt9E8PqlKBytyxMyff7DIgCrALWqd03bOcBKYw4ViA/FVHzLIxAYVFDH+cwpAWF4rMSU+eA1Auw@lists.infradead.org
X-Gm-Message-State: AB4q+uEu7svhrH12vM57qoR+6TfQgnPvW3fKHWUFBM763IwRyr38jPJ2
	FIAIt7/1mekrWsvuSvQinPrqQEGVzDnQ+8/BE/3BEIy1gf6eV1zN136ypBm6x4YXmVs=
X-Gm-Gg: AZFdTZd+TrlMlydKmZRncXm3zpGnov44KOv61t0NRQ+E3KTVdmESVqiseLo1WVR4qkB
	dexzzaZW8F6yMLFcAXQnznqHYsGs7ptj7Sl+kwhG16s0vqaKpLkrzaZuUclaw2dOmXQ+kfmJEeP
	/0+kZu7GVCRWXKxDt6uY+uV6JmKfiR7o75x6hcaze2y1L00PqqrjP81TpIAbr6xMBcTFsm0v4G8
	w6tpL8dR02r7hgm22zvgaHAC6dt2vb4Q7GqALOafO+hs3KcQo5YYmbBnvOvfsr27Ulhems/LttJ
	kcmoI7O3hPBA0w/alILFQbwU1JR4EQK5CtetJRJWhrOOr8kCwIJBR231z1HW9X5PrxUtxrMvnjb
	qsdQ5eCZ0auuJq+wcHFh5L7EnylN7G31M1T4mOFGrrPJyUeVrNk7nmP4GpA3CimmKGEfB0eTLex
	ZgoPw6vrN8/TneB7IHiYKE2/oOFeczDN8sFRNDrNuZ+VcU+1vf6eALNPJHUTYrtQw2DM83MaaDK
	kT+DarJMV5JCQHlW7ZbL3r0iy9hwUX+U4dYbH0SbVApu504IXEchB270xeH/BqDtTmhNTARk9VA
	gz9R7oZk2Y8T10eIRZ2a8hNYmukkquVJlbP4o6PYHcpY2XI=
X-Received: by 2002:a05:6000:288b:b0:4e1:934c:e029 with SMTP id ffacd0b85a97d-4ea5d283219mr3795984f8f.30.1797419791217;
        Wed, 16 Dec 2026 03:16:31 -0800 (PST)
Received: from [127.0.1.1] ([151.42.79.162])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5c7fdsm5015937f8f.30.2026.12.16.03.16.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 03:16:30 -0800 (PST)
From: Valerio Setti <vsetti@baylibre.com>
Date: Wed, 16 Dec 2026 12:16:19 +0100
Subject: [PATCH v6 1/7] ASoC: dt-bindings: add amlogic,gxbb-audin
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261216-audin-v6-1-8589dad916ff@baylibre.com>
References: <20261216-audin-v6-0-8589dad916ff@baylibre.com>
In-Reply-To: <20261216-audin-v6-0-8589dad916ff@baylibre.com>
To: Jerome Brunet <jbrunet@baylibre.com>, 
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Kevin Hilman <khilman@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>
Cc: linux-sound@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-amlogic@lists.infradead.org, 
 linux-kernel@vger.kernel.org, Valerio Setti <vsetti@baylibre.com>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3684; i=vsetti@baylibre.com;
 h=from:subject:message-id; bh=ARkz2qe14kdTUIl8XiIJtusjVMgWCLZJUnJgvRR70lQ=;
 b=owGbwMvMwCV2z3ty7kUrRgbG02pJDNlKxdzumdyCjOfvJV07/2j2raqd91+UzI/ay/R3wdsLD
 ccb72xf1VHKwiDGxSArpsjCMv3e74JStYfGCScLYOawMoEMYeDiFICJzDvByNBi+4bxALPG34o9
 P/J++jcHThZqafbcKeYtvS5r5d7kOX6MDL+c98wT7zKf8/s/x7F5UnsmKHJ9t7G/YFG71zVP7rd
 IETMA
X-Developer-Key: i=vsetti@baylibre.com; a=openpgp;
 fpr=0497DEFB707526E13360C970DE4B936DD13A0100
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_031633_281226_F490E782 
X-CRM114-Status: GOOD (  14.12  )
X-Spam-Score: -2.1 (--)
X-BeenThere: linux-amlogic@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-amlogic.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-amlogic/>
List-Post: <mailto:linux-amlogic@lists.infradead.org>
List-Help: <mailto:linux-amlogic-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-amlogic>,
 <mailto:linux-amlogic-request@lists.infradead.org?subject=subscribe>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "linux-amlogic" <linux-amlogic-bounces@lists.infradead.org>
X-Spam-Status: No, score=-18.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

AUDIN provides I2S audio input support to the Meson GXBB and GXL SoCs.

The AUDIN block on GXL is identical to the GXBB one, so "amlogic,gxl-audin"
uses "amlogic,gxbb-audin" as fallback; the SoC-specific compatible is
added so that differences can be handled later if any are found.

Add also a header defining the indexes of the AUDIN DAIs selected through
the sound-dai cell (FIFOs and PCM IN/OUT).

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Valerio Setti <vsetti@baylibre.com>
---
Note for Krzysztof: I kept your 'Reviewed-by' because since the last time
you reviewed (in v4) the interface is basically unchanged:
- I extended the AUDIN register range to 1KB based on an offline
  discussion with Amlogic engineers.
- I added an header file for the DAIs.

However if you deem that you want to take another look please let me know
and I will remove the 'Reviewed-by' tag.
---
 .../bindings/sound/amlogic,gxbb-audin.yaml         | 69 ++++++++++++++++++++++
 include/dt-bindings/sound/meson-audin.h            | 11 ++++
 2 files changed, 80 insertions(+)

diff --git a/Documentation/devicetree/bindings/sound/amlogic,gxbb-audin.yaml b/Documentation/devicetree/bindings/sound/amlogic,gxbb-audin.yaml
new file mode 100644
index 000000000000..19f40ffcda4a
--- /dev/null
+++ b/Documentation/devicetree/bindings/sound/amlogic,gxbb-audin.yaml
@@ -0,0 +1,69 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/sound/amlogic,gxbb-audin.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Amlogic GXBB AUDIN audio input controller
+
+maintainers:
+  - Valerio Setti <vsetti@baylibre.com>
+
+description:
+  AUDIN is the audio input block of the Amlogic GXBB/GXL SoCs. It supports
+  various input formatters (I2S, SPDIF, PCM, HDMI) feeding three FIFOs that
+  transfer captured samples to memory. The sound-dai cell selects the DAI.
+
+allOf:
+  - $ref: dai-common.yaml#
+
+properties:
+  compatible:
+    oneOf:
+      - const: amlogic,gxbb-audin
+      - items:
+          - const: amlogic,gxl-audin
+          - const: amlogic,gxbb-audin
+
+  reg:
+    maxItems: 1
+
+  resets:
+    maxItems: 1
+
+  interrupts:
+    maxItems: 1
+
+  clocks:
+    items:
+      - description: AUDIN peripheral clock
+
+  "#sound-dai-cells":
+    const: 1
+
+required:
+  - compatible
+  - reg
+  - resets
+  - interrupts
+  - clocks
+  - "#sound-dai-cells"
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/clock/gxbb-clkc.h>
+    #include <dt-bindings/interrupt-controller/arm-gic.h>
+    #include <dt-bindings/interrupt-controller/irq.h>
+    #include <dt-bindings/reset/amlogic,meson-gxbb-reset.h>
+
+    audio-controller@a000 {
+      compatible = "amlogic,gxbb-audin";
+      reg = <0xa000 0x400>;
+      resets = <&reset RESET_AUDIN>;
+      interrupts = <GIC_SPI 7 IRQ_TYPE_EDGE_RISING>;
+      sound-name-prefix = "AUDIN";
+      #sound-dai-cells = <1>;
+      clocks = <&clkc CLKID_I2S_SPDIF>;
+    };
diff --git a/include/dt-bindings/sound/meson-audin.h b/include/dt-bindings/sound/meson-audin.h
new file mode 100644
index 000000000000..3003e83c920a
--- /dev/null
+++ b/include/dt-bindings/sound/meson-audin.h
@@ -0,0 +1,11 @@
+/* SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause) */
+#ifndef __DT_MESON_AUDIN_H
+#define __DT_MESON_AUDIN_H
+
+#define AUDIN_FIFO_0		0
+#define AUDIN_FIFO_1		1
+#define AUDIN_FIFO_2		2
+#define AUDIN_PCM_IN		3
+#define AUDIN_PCM_OUT		4
+
+#endif /* __DT_MESON_AUDIN_H */

-- 
2.47.3


_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic
