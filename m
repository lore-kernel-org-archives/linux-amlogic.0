Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81CF7608EC87
	for <linux-amlogic@archiver.kernel.org>; Mon, 21 Dec 2026 17:50:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=uyVOU/X9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=/BOEc8308ueR5eSqMQsUDn9YijA7SYG5/KD2xzMy0to=; b=uyVOU/X9KQF7kTZ5+qDKpqcwxk
	7AJFNo0lVKpewXCs1EFtCPih2I3oXWRa4jC2sgKJwG6d1jJoUtJybxHIP9bQZy4w9ecejWtxOuZNY
	cEJ63a9qJblpFHLqwRGsYCfOTiP56xh63oJn4q3mJVOb4h0UAEDHXaOJ7lB8dSPi9TxTIdu4PMzCQ
	7PXO5QQMpsSUALGoxDaKFUwBA/LVPdbEZ2YzgQhQJ+SIgWfanDzqYhm3rsmND6qG+JGgz3whGpZ/A
	o6qlIG69IC5bNp4HNWcr3YevETuIE1YafFRA9O+3aWtk9RI8N+B6bKslkycriGQIimBCxjciCkrjb
	1EC7/XJw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfhWX-00000008qRC-0Sqe;
	Mon, 21 Dec 2026 17:50:13 +0000
Received: from mail-wr1-f44.google.com ([209.85.221.44])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfhWO-00000008qIG-2r2k
	for linux-amlogic@lists.infradead.org;
	Mon, 21 Dec 2026 17:50:07 +0000
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4eeeb4fbd5aso1298168f8f.0
        for <linux-amlogic@lists.infradead.org>; Mon, 21 Dec 2026 09:50:04 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797875403; x=1798480203;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cSTm4hyjklmrS8OJCWQRLGgSqkBlq4iVyFCrs+8e5tk=;
        b=unclIhJl8wy7BL+nbGwxy+SgmL1ZUM/HPGGs6uV7E33ze1u9o16000b6N2a3jYnM0P
         hL/eHjJ8C+wuFGvVYz/OrDxe6IWzJ2w/JW0DpQFjqyFQgmRTZrV8LnQHbN+iyJDfeEC4
         dkIDjaSCPvwVQg8mksiFhC5qBYLH34oqw7BM+EindOWvjETHUk8EPomOc286AHxi7+4f
         Aqv7cc9PyooG7splvJ0jx0PMv/FCES8s2bB3F0j0Z8XPN0nd1jT3Tl7M4w5C4c6Xzulm
         HsjY821NQfzOV+qPyE2B1gs/BlSwE0Sfv6gxyDaAQtu54JUxxxy0+l28SBhtiIuz9BZc
         /9SQ==
X-Forwarded-Encrypted: i=1; AL+hErGnDWHWQOnZwNBXf2dudLXRMI/x6ZEu6ntPf+QrA0NdlLkyBtWe7XykS2El+8WgFuJkaL6U07PLAK2Cupe4@lists.infradead.org
X-Gm-Message-State: AB4q+uFNayEIvSUp3qUqt3TfiqPG4KosFtUU/rmQQbtDDjWCTBk3cZJR
	AwKU4BXt32riqMPqT50ObFTJmuq8FFQ9UtmKncrvEuD4t+bkDRvb+uNr
X-Gm-Gg: AZFdTZeEklDmAR+02SVBO7xdJT9X8V3HEVfoytPKPyJAP0NBHJPCrC2iZgy3uAYJqXu
	P5WHZ5OHOF9+PAoWEnlTmTjj3HPA5fe3jCs6Fi2RJfVvQ8s/jQywZKOiXf6dxAGlhOvWbsTujSW
	1+GXPr1K702BakpD819/IqUV4Y4jPn5vdkKhKv+74bT+lkG2xQAxyLRlK2CcdVQCDCyq1LNltT5
	gMTn8kAF+2R4GjuXNtkYtYmTD37tSHJnx0zyoUT3QSYPXdGgHk1N3xkKkH3eywVmb8K9P//hhKd
	1RjqoYwp+PNf49/EAjaJYcod8OoqkkAR8ng2BAQ1rLbCoNGkfn5jRdTrJ3bF9pgUcq9I5UA2otd
	ZJfPKscp4gCZQVFSdSmsbmJVXLjuzIJZ1w0zd9s9VA/oJ2KanGoTWELtzAVZWtZKUfqCCcLzUvY
	l7svaZt3CjIleVwwmBC+7yn7h0+1n1l3++orx8VNILNXmOvalcWAjRV+/QWRJtHPEqL++261vQW
	WEcMZERpy4MGqU4Bj4j4gpPm76TqSnMsBlaKOEn9OS2LO93KdfpSBf3J8ugTucmb68aNMU+sXV+
	3/SrP34k+UAX7Z7ZCMOMRKsNZce3TVpohQkBlLyaYv0AuvGfQmHpHjr2pjdTMDc1byzFvaqUSf/
	TvIzPFHzxu6c4xoG2GGAgD33+i3hSla37HvRwYOKfetln3Q==
X-Received: by 2002:a05:6000:2c0b:b0:4a2:edb3:5d45 with SMTP id ffacd0b85a97d-4eee443a906mr13916700f8f.41.1797875402595;
        Mon, 21 Dec 2026 09:50:02 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef9d2c7288sm13643536f8f.58.2026.12.21.09.50.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 09:50:01 -0800 (PST)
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
	linux-amlogic@lists.infradead.org,
	Chuan Liu <chuan.liu@amlogic.com>
Subject: [PATCH v2 2/3] arm64: dts: amlogic: t7: add the Mali GPU
Date: Mon, 21 Dec 2026 17:49:57 +0000
Message-ID: <20261221174958.478862-3-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221174958.478862-1-tanure@linux.com>
References: <20261221174958.478862-1-tanure@linux.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_095004_740814_796D63C8 
X-CRM114-Status: UNSURE (   9.14  )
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
X-Spam-Status: No, score=-18.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
index aacdd0db1ca2..75e6498e7d70 100644
--- a/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi
+++ b/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi
@@ -241,6 +241,35 @@ scmi_clk: protocol@14 {
 		};
 	};
 
+	gpu_opp_table: opp-table-gpu {
+		compatible = "operating-points-v2";
+
+		opp-250000000 {
+			opp-hz = /bits/ 64 <250000000>;
+			opp-microvolt = <860000>;
+		};
+
+		opp-400000000 {
+			opp-hz = /bits/ 64 <400000000>;
+			opp-microvolt = <860000>;
+		};
+
+		opp-500000000 {
+			opp-hz = /bits/ 64 <500000000>;
+			opp-microvolt = <860000>;
+		};
+
+		opp-666666666 {
+			opp-hz = /bits/ 64 <666666666>;
+			opp-microvolt = <860000>;
+		};
+
+		opp-800000000 {
+			opp-hz = /bits/ 64 <800000000>;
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
