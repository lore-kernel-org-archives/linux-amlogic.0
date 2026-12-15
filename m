Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1AE85606A321
	for <linux-amlogic@archiver.kernel.org>; Tue, 15 Dec 2026 10:36:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=TLYUoGil
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=6WoKfzq8baGaJJM2inR8c1LCfNwrl/QfIqQR0Nld4y8=; b=TLYUoGilqapa0rDirKiWm1agWG
	YHpRcOfmV+7umlBiKarL8oFT0nwNmgSnBlbQbqEyqxZoEazc0XA+D1rMGVhS25x+4LkRWTkeW8zjw
	rTuXip2PM03GnK8+41Fv7pxmNFRYimyGkmtI8GGTfMhck39v5Pj1poEkYx5KMX2D7oZThQa3tG3/I
	wwJs1B/MeVwtMekGLGgwbVrqwXs8kFzZEXEBZ0U6Ojdb5BosjjgBqoD8gvKmZkvTnQhiI1f3Y9OUA
	nzmi+o15kT7s7wct4qOuGlnYycYb57LAt86o1dmsfgw/wXiA2XtL4IjdTGLCoaKJWyem1DgV12ygI
	rV0s0fcw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdPtQ-0000000AB2l-2bnH;
	Tue, 15 Dec 2026 10:36:24 +0000
Received: from mail-wr1-f49.google.com ([209.85.221.49])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdPtK-0000000AAwT-2UhM
	for linux-amlogic@lists.infradead.org;
	Tue, 15 Dec 2026 10:36:20 +0000
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4a357b1c649so419537f8f.3
        for <linux-amlogic@lists.infradead.org>; Tue, 15 Dec 2026 02:36:17 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797330976; x=1797935776;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yucY82lDO5Q4Enpxor38oEhe6DAOGxTfa+Xtli6CkmY=;
        b=GcVUwnppAkkT8usk/el2jZGt75kkf57daEyB5xOZ+DaQkVFCl5rHFBCTp0upiSXDZx
         PXMCQO7Ju2w1bAik5cwzQnR40RXhRamakukjNUrTLZS7mYdMO/APPsBzVA78mPy2xhDE
         mgUJCjeOMnc3pBzeREx7QGVOYT/fPK9YEKvqjYUSnegIRO3CiLopNcEiGtXAwvnEW7mh
         m8ZlJHFasiZJsuw8NaQbuj32FnmGArR31cA19MnS/iLOuLt/ueV92liHN3l6U5uj0/sO
         q+zIBHIw0JpBQzR5QeBnJNmoX607m2/igkDisF+zmz2WxYveLmXVJcOnsRuVRC4Vlbo4
         n7sQ==
X-Forwarded-Encrypted: i=1; AL+hErG1VJOep6drqt+p/M3T1ajcmMAclmPbm6J9wM9LaKp+w8amjnq8xKKF15PQDocaJRsbnzSaMIV8B98Sncy8@lists.infradead.org
X-Gm-Message-State: AB4q+uHkpgw6Rb5ZDBcj0LXiO30saiQ6U+JJIUAqVK5wek3zuQsVtTBS
	LoF7g2339Yghl+/YtGxJSFffjeGyadWdpaNEcEoGJmIdeDzO9lvj3mza
X-Gm-Gg: AZFdTZfg6QZG6eTA8Z+kiKTwUCpblDcNooLT1zF+bPalIBMqyqX2uoE7DIDASn10A7J
	Z+6mL4yS573iItJy9PM+ioVAG3SaJGvfFhLfB7Km0j9YkFOmH3hLV9lGnL0EeykwnjchsMhS7Y7
	pqR3QWbq1hFrJOl7DOTnM0olVlFqPEbpd9tx99nLospcs5hxXfFjPO2LeaJFiNzVO0i3cYUhGTz
	LH+jCkifGMjfpMb1/VC37eFJNswS2nu2ArfSf5pRljxKYloSO70Voa5kcMi/iwPd8OYkMr3Kuu0
	Nvg+P5TEMza8QBpVmeZmqu0E+/N86uOG/8UPvFTutqo6zuAZM/Sh0D0i5kYaSwCEoIrwzaMFoIo
	WsVq3fRlNYvIrhXBnkrrufg5ierESJGBv53C9rRK24M7wl+fHfoizMirThxZDngjniz08izxd5+
	GPD2QbVX3REY8V3iLaW6GrdiI+wGQd7Bnxh0npBjj2fAYGayP+MYkL9yM7AMbLpSJ7Kcm8/pLqj
	TfzdrQUYopB/6zVhZWVSIh9mlDnSbKYnxaKbwx23+d86k4aQaHtYW7PDZTo/teKFcEyi1uxhQ0/
	OGcg6D2Y9PQKlR3rEqLW1WeNLEpqtAe2m0M6jCSgpBT4hlE1V4x8blQa8sdAZS71wKhizDwcKot
	obEkJzI+V5emfdATRCtbHEjPQHKIuM3Ifa+U4aLi+THSADg==
X-Received: by 2002:a05:6000:1a8d:b0:4e5:11ba:915e with SMTP id ffacd0b85a97d-4e9257de739mr2899787f8f.43.1797330976392;
        Tue, 15 Dec 2026 02:36:16 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e977cf782asm2611452f8f.6.2026.12.15.02.36.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 02:36:15 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>
Cc: Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Boris Brezillon <boris.brezillon@collabora.com>,
	Steven Price <steven.price@arm.com>,
	=?UTF-8?q?Adri=C3=A1n=20Larumbe?= <adrian.larumbe@collabora.com>,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org
Subject: [PATCH 2/3] arm64: dts: amlogic: t7: add the Mali GPU
Date: Tue, 15 Dec 2026 10:36:10 +0000
Message-ID: <20261215103611.49320-3-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215103611.49320-1-tanure@linux.com>
References: <20261215103611.49320-1-tanure@linux.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_023618_681276_7C2F9A44 
X-CRM114-Status: UNSURE (   9.95  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -1.0 (-)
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
X-Spam-Status: No, score=-18.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add the Mali-G52 GPU, its OPP table and a GPU cooling map.

The GPU is cache coherent: the vendor kernel sets its port to ACE-Lite
coherency. Without dma-coherent, it reads stale data and its jobs
fault.

All OPPs keep the 860 mV set by the bootloader, as the vendor kernel
never changes this supply. 285 MHz is left out, because switching to
its fclk_div7 parent caused an SError.

Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi | 64 +++++++++++++++++++++
 1 file changed, 64 insertions(+)

diff --git a/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi b/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi
index aacdd0db1ca2..c44828d76ab6 100644
--- a/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi
+++ b/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi
@@ -241,6 +241,35 @@ scmi_clk: protocol@14 {
 		};
 	};
 
+	gpu_opp_table: opp-table-gpu {
+		compatible = "operating-points-v2";
+
+		opp-249999996 {
+			opp-hz = /bits/ 64 <249999996>;
+			opp-microvolt = <860000>;
+		};
+
+		opp-399999994 {
+			opp-hz = /bits/ 64 <399999994>;
+			opp-microvolt = <860000>;
+		};
+
+		opp-499999992 {
+			opp-hz = /bits/ 64 <499999992>;
+			opp-microvolt = <860000>;
+		};
+
+		opp-666666656 {
+			opp-hz = /bits/ 64 <666666656>;
+			opp-microvolt = <860000>;
+		};
+
+		opp-799999987 {
+			opp-hz = /bits/ 64 <799999987>;
+			opp-microvolt = <860000>;
+		};
+	};
+
 	soc {
 		compatible = "simple-bus";
 		#address-cells = <2>;
@@ -885,6 +914,33 @@ hevc_tsensor: temperature-sensor@9a000 {
 				#thermal-sensor-cells = <0>;
 				amlogic,secure-monitor = <&sm 5>;
 			};
+
+			mali: gpu@400000 {
+				compatible = "amlogic,t7-mali",
+					     "amlogic,meson-g12a-mali",
+					     "arm,mali-bifrost";
+				reg = <0x0 0x400000 0x0 0x40000>;
+				interrupts = <GIC_SPI 146 IRQ_TYPE_LEVEL_HIGH>,
+					     <GIC_SPI 145 IRQ_TYPE_LEVEL_HIGH>,
+					     <GIC_SPI 144 IRQ_TYPE_LEVEL_HIGH>;
+				interrupt-names = "job", "mmu", "gpu";
+				clocks = <&clkc_periphs CLKID_MALI>,
+					 <&clkc_periphs CLKID_SYS_MALI>;
+				clock-names = "gpu", "bus";
+				assigned-clocks = <&clkc_periphs CLKID_MALI_0_SEL>,
+						  <&clkc_periphs CLKID_MALI_0>,
+						  <&clkc_periphs CLKID_MALI>;
+				assigned-clock-parents = <&scmi_clk CLKID_FCLK_DIV2P5>,
+							 <0>,
+							 <&clkc_periphs CLKID_MALI_0>;
+				assigned-clock-rates = <0>, <800000000>, <0>;
+				resets = <&reset RESET_MALI_CAPB3>, <&reset RESET_MALI>;
+				power-domains = <&pwrc PWRC_T7_MALI_TOP_ID>;
+				operating-points-v2 = <&gpu_opp_table>;
+				#cooling-cells = <2>;
+				dma-coherent;
+				status = "disabled";
+			};
 		};
 	};
 
@@ -986,6 +1042,14 @@ gpu_critical: gpu-critical {
 					type = "critical";
 				};
 			};
+
+			cooling-maps {
+				map-gpu {
+					trip = <&gpu_passive>;
+					cooling-device =
+						<&mali THERMAL_NO_LIMIT THERMAL_NO_LIMIT>;
+				};
+			};
 		};
 
 		hevc_thermal: hevc-thermal {
-- 
2.56.1


_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic
