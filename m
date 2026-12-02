Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D39560A5BE9
	for <linux-amlogic@archiver.kernel.org>; Wed,  2 Dec 2026 10:11:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=CRaNLWbZ;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VYx/14Jj
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=FlSxw+MZRTglulRJrRleviuyRFVIcZ+gCFioV2nYFU4=; b=CRaNLWbZFYF6+RKyOPh5Fb6c1e
	5xfMUw8hgef0BNcHVQNVC1F/+gLDBxBfQboOjknUA/zKULdPKg8x+giqSG8AqZgZqKbadVrHlXfL+
	KNgInmTaRJKNTp9d9cfjlHG5pg/yl6sMiVNCnywk2Jv+4+mwAmCfxUZTB6GC++Qd+B4bXBhMI0FR/
	9WLtj30vQrawqEJiGNMit7xBZqh3Dc0W09jr3q5tgqyFLG83Xj5G0+l2L3N1ISd+V9OVDsZnzZBFy
	P7TS8vFFwWVLsMetRbjamnnct6ELTVL5bO1Cts8dcE7//wlnESchkDUXcAlKjS3eNfsB7AX0TKTyI
	3aH0bFHg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYhIs-0000000B50K-45V7;
	Wed, 02 Dec 2026 10:11:10 +0000
Received: from mail-wm1-x32b.google.com ([2a00:1450:4864:20::32b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYhIi-0000000B4f4-44AH
	for linux-amlogic@lists.infradead.org;
	Wed, 02 Dec 2026 10:11:04 +0000
Received: by mail-wm1-x32b.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so118796125e9.1
        for <linux-amlogic@lists.infradead.org>; Wed, 02 Dec 2026 02:11:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796206259; x=1796811059; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Gs/a4DDZkULpkfxaE5kGJ7kgjNQPkZBpTJ4KeEOsPSI=;
        b=VYx/14JjYz0HfIRIFPzgxV0Y7kwsdQVIEDWOMrfIY7ic8iW+KeZ7LT991e9wuKuHkw
         TIeLafBgUwcWEqPGUmUkA5HI4Ha+5R4oQTSJ393M4RTs7C/+OYYa4vxZ916DWUcpvUNK
         B9/gm14GxYGekICMuglFOnERj66tbh9bPyYF0wO32qQZkXZJL/l2bQvGxv7dMc/Jp40c
         HzjQuFKaR2ht6prMq3K23kKgQtux8z0BeAb8itRm3xvSwB2npG4M8iQiX+X3AhiqBYLt
         cIzJzVrPex1d+VKmKcNNu9/m1TDFlKkpuxvKe2Xb+/HuqUj6bNg/tiIcwFufhkJG5fu+
         74Yg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796206259; x=1796811059;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Gs/a4DDZkULpkfxaE5kGJ7kgjNQPkZBpTJ4KeEOsPSI=;
        b=nNSmrzi5M+yAQ7iKMl68d6RN3RBYDK6YjO0XCRrC2MSa5ITmqLOeKmYBBcnwx1i9WF
         DAiduvmO4Lc3rmYU1iOYPmrzCofd1ZJz1rdMWa9oEyMV6ULaUd1wd7KsSVRPpm2fjcxm
         Ts/t5wHd+2KE04Mscpitvrcb7G3mF1L6YCZgqpRT+GbMb3OhnIxTPbjct9v9VYifXxRV
         CvwgaUCgMm04wRebFuNVxmzKAphEWBsEfkz5X+3Rj4ByfaSsDqkBH1ueKr/YqlQB5xGz
         /pzozPxs0m0d7NfUPxjpn5/eCwKGNoZ30FPYjf9ZxI8dmgyKc1dfQDCajRNiNr8hz6H9
         PCvQ==
X-Forwarded-Encrypted: i=1; AL+hErEYRAXX5HZRwAFDoQdL4WEPZoDMdlrWzZOIaJXmZ30UETO9aqMV4Q6H1YYJu2ofkEbIyjYE9pADbjfBgI73@lists.infradead.org
X-Gm-Message-State: APuU4Z9WrqE9vwog6yAey1IsbU9wuGjloffbYJb1Zb2fvpYdilOXB2AB
	79eiSeKst0iNhjAOlw8WGNYxYrZMDIJawuw82JNqoQ8wJn9g0X7fTyvv
X-Gm-Gg: AZFdTZfwvtBAkie6Nu66NPuVqYVfUL6uT/ozrP6ovxtpk8As4TiiWtx1jZ/F1G5B++Q
	UqWtjMMMgEC65pgOhH3K/XjgvoQRSK1H+nSyM+UXrcSoY0HoqvYtCMCm4Qmr9/UiY52DoNbjEdt
	Ep5xXbcXEzzHun4heTICJ3WHiV8ZMqXaWVtqxQghisCevPDFm4AGH84SAhEBGG/K0w/fy48FawD
	QqwRZEHnqa9yYpV9pFMiUXwkLNAC7J4ZEw5I2KNDMkGuZCJFJ8B3eBG6v6UUEAVg96YELZKQfBy
	xn4nkHCHiBN/P/oH5juSrpZaBbyDoD7bi8ow4JiDMHmjaA54OwyqK2JuFnGaLsaatFVn9P9NN/g
	r7s74Ehzs2YdOpEkUNN8p41/JWuLR6vfcZnvxMk40dxMDGn+6ihRFe3wCVxGjj7RRZ4sMe6D4Hm
	peHJ5J7qn6zYvu35xOKGVflnjg3YYohaQK4oQpvflM65CfLpZpL14dgrQmSGbdOvakUcTjHTCjy
	RAL0X69ytA73UW2xbjQPzLVAy/JjThnAdz4hmEUif6qssq1ZbchzQ1r86nOn0lwkG+KDgI+HVWO
	V0JSXnU0kruOY/NJGQn1oclAdeAQYEUwVRIAUQ1AFT/gtg==
X-Received: by 2002:a05:600c:4e4c:b0:4b6:5dac:b61e with SMTP id 5b1f17b1804b1-4bb88938d2dmr739632405e9.32.1796206258824;
        Wed, 02 Dec 2026 02:10:58 -0800 (PST)
Received: from localhost.localdomain ([79.117.198.103])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb88402ce9sm899268965e9.0.2026.12.02.02.10.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:10:57 -0800 (PST)
From: Jose Nieto <jnieto.alaber@gmail.com>
To: Corentin Labbe <clabbe@baylibre.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S . Miller" <davem@davemloft.net>
Cc: linux-crypto@vger.kernel.org,
	linux-amlogic@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Subject: [PATCH v15 29/35] arm64: dts: amlogic: use the system clock for A1/S4 crypto
Date: Wed,  2 Dec 2026 11:10:30 +0100
Message-ID: <20261202101036.116145-9-jnieto.alaber@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261202101036.116145-1-jnieto.alaber@gmail.com>
References: <20261202100714.115460-1-jnieto.alaber@gmail.com>
 <20261202101036.116145-1-jnieto.alaber@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_021101_200806_CFDFD514 
X-CRM114-Status: GOOD (  10.43  )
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
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The A1 and S4 crypto engines are clocked by the SoC system bus clock
provided
by the peripheral clock controller.  Use <&clkc_periphs CLKID_SYS> and drop
the synthetic 64/166 MHz clk81 fixed-clock nodes.

Signed-off-by: Jose Nieto <jnieto.alaber@gmail.com>
---
 arch/arm64/boot/dts/amlogic/meson-a1.dtsi | 8 +-------
 arch/arm64/boot/dts/amlogic/meson-s4.dtsi | 8 +-------
 2 files changed, 2 insertions(+), 14 deletions(-)

diff --git a/arch/arm64/boot/dts/amlogic/meson-a1.dtsi b/arch/arm64/boot/dts/amlogic/meson-a1.dtsi
index 396260b7b398..1b064c556c68 100644
--- a/arch/arm64/boot/dts/amlogic/meson-a1.dtsi
+++ b/arch/arm64/boot/dts/amlogic/meson-a1.dtsi
@@ -691,7 +691,7 @@ crypto: crypto@6000 {
 				compatible = "amlogic,a1-crypto";
 				reg = <0x0 0x6000 0x0 0x48>;
 				interrupts = <GIC_SPI 120 IRQ_TYPE_EDGE_RISING>;
-				clocks = <&clk81>;
+				clocks = <&clkc_periphs CLKID_SYS>;
 				power-domains = <&pwrc PWRC_DMA_ID>;
 			};
 		};
@@ -775,10 +775,4 @@ xtal: xtal-clk {
 		clock-output-names = "xtal";
 		#clock-cells = <0>;
 	};
-
-	clk81: clk81 {
-		compatible = "fixed-clock";
-		#clock-cells = <0>;
-		clock-frequency = <64000000>;
-	};
 };
diff --git a/arch/arm64/boot/dts/amlogic/meson-s4.dtsi b/arch/arm64/boot/dts/amlogic/meson-s4.dtsi
index de173f40e15e..c004ab7bbdfd 100644
--- a/arch/arm64/boot/dts/amlogic/meson-s4.dtsi
+++ b/arch/arm64/boot/dts/amlogic/meson-s4.dtsi
@@ -71,12 +71,6 @@ xtal: xtal-clk {
 		#clock-cells = <0>;
 	};
 
-	clk81: clk81 {
-		compatible = "fixed-clock";
-		#clock-cells = <0>;
-		clock-frequency = <166000000>;
-	};
-
 	firmware {
 		sm: secure-monitor {
 			compatible = "amlogic,meson-gxbb-sm";
@@ -631,7 +625,7 @@ crypto: crypto@440400 {
 				compatible = "amlogic,s4-crypto", "amlogic,a1-crypto";
 				reg = <0x0 0x440400 0x0 0x48>;
 				interrupts = <GIC_SPI 24 IRQ_TYPE_EDGE_RISING>;
-				clocks = <&clk81>;
+				clocks = <&clkc_periphs CLKID_SYS>;
 			};
 
 			gpio_intc: interrupt-controller@4080 {
-- 
2.47.3


_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic
