Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E76A4606A31D
	for <linux-amlogic@archiver.kernel.org>; Tue, 15 Dec 2026 23:01:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=v/Wfdi9B
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=kWA3q2d7pjttks0uDTSzyZQx028P/Znchpz2TB6zp7Y=; b=v/Wfdi9B/t+QpTcct7ZbVnFD/5
	n0zMJ0JBeOwwB2U8fNbUWK7vSf9DyeY57ZOaSu63EmvCYFMYc7v7GKQlZsRLQINPTud3Ozb7B4Vav
	DxImfHOkCZm/+Yrd/930UnjhXRb+rWQw+iBkd8sGqsr6nOK7E/mz+ALYXJLoIbXdTzVG7yIshr8jb
	Y7Zbb3YG2I3/2xnnk3IDfweweSI1p0dmWpWnmjRaC+HP+/ys3A/8a+Ly9OS3hd95PSQVnDOr3iu7L
	py9aHnLeCwfh+hhhMZcfhJsJvgr/KtMN4bIiusGOMogW2Makpf5Gy5wpzKJUvFx5Jj1QbKGDpnblr
	u5Lb7EHA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdbWN-0000000BnbF-2kuo;
	Tue, 15 Dec 2026 23:01:23 +0000
Received: from mail-wm1-f46.google.com ([209.85.128.46])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdbVq-0000000Bn5k-2qzz
	for linux-amlogic@lists.infradead.org;
	Tue, 15 Dec 2026 23:00:53 +0000
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bc39f8eb98so9964855e9.3
        for <linux-amlogic@lists.infradead.org>; Tue, 15 Dec 2026 15:00:50 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797375649; x=1797980449;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7CaMIe1+32O9X27r3lfjHcAbHiKSVCfzCa7mHfQvd2U=;
        b=LOH0yivbz20uhSw+qE3iwIY1NAt/Skf5y3IX9Nw3qZeNotGhrDN4Cn0YumfB5nmPCY
         7T37E0xzicAoSq9+r1K0ILDIHostLJDF1Rn32L+KP3Z81qNqSBzeDATbAPemkQmDLK+v
         Aj0HJrOxvEZEgxJMI253Oid/mBwDoHu9gmzmiQlSuB0gMjH8++H6S8aOcHGcPjYYS3C2
         qrP3O1NE1c7yM3qt2qvlag0pVKP++Zka04/RKUSaiKluSbQLSiZr1UpfQdpkf2/ZWzH5
         VgVxBaGml6mcIhD6JbBAnc6+GFky0FWdJ3L9tf8J7M1e/Qj5oJeT0aGivGs/zePzexlv
         9rFg==
X-Forwarded-Encrypted: i=1; AL+hErF4yxtqYRjMIBkU+OAEAvbiAZnEpcNfx4656tQ4ROek2yfJoeDTrp+leeiPPP4/kt7uVvNrs8y3+AOfOFGW@lists.infradead.org
X-Gm-Message-State: AB4q+uFvRJpp51V6mJETaA2sGoHhjCnIhi95taj5G/x46GR1ybyN0u3g
	Yw+NZkLiglZ1UF2E9qGDIzmZU1mqag3tlF++zdaLaCX3aTjk8D44oT5XZg/a/lMS
X-Gm-Gg: AZFdTZd2E6FCOLXvgHtOKp/UEgkgaQcAHl6MBRLZtuAv3UrRstcDEJreklRIlnCL6oN
	vgs4saw0T0VcGSJn4ZBnJk3WeJeCEaT5SFZjzWVvjYHZFuXUPZi69jyDhf51WJbgMyx99q1SVIt
	x+0xjgLJQmC07fX0PlGJO7zfZyAXlA7TYxcL5LDTY8/QWMMeRH1HB6SYApQTcRJqbhqoRitB5OW
	P88rWZeSNZJ/khZLQ+q0XWGeIIcEZouJy72oFaLvFKtWGLToRqv0W9/dtB7yF+iYB4qGi3iQ8ur
	JxBjOgPLO7vs7IIIOH+ILd/4u/kbsWC5CWPR46FTsVZ4N8joffcwO6v/8q7UqB8pvs2G5luHaej
	J+Y6PqFTstdQHRk38Q8zvd4pp3bxNvnA4e1oHs9gmAHXC4/9LThpoHA3xrNCVYuf/F9IDGRHmru
	D+9e8XM8Bu4/XOF7QiCFOw/Pbh7IXDNFIbwmqpLXI5M02GRdlHkQNw3iWNLHPdQ5jEUgnh864YZ
	8wgrJ2DkG9Mw9PMGk+Rz+ahcxKqVoCXdDSRXlVNqbRU6VDzfZisd7ahIzYKJVR3nVVE4eIxHvfS
	NqOO+egv3l4GOxDgcSv+RmRetebgXC73qBKOqj/YGmle7OglKVKhOSZQEkVKUqiY8LXP+7uXK9z
	gO42zcpi33jri2GQy4qp1J3IZ
X-Received: by 2002:a05:600c:698d:b0:4bc:9068:fc57 with SMTP id 5b1f17b1804b1-4bd92d1f41amr11884855e9.14.1797375649005;
        Tue, 15 Dec 2026 15:00:49 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd9348ec04sm8638465e9.4.2026.12.15.15.00.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 15:00:47 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Lorenzo Pieralisi <lpieralisi@kernel.org>,
	=?UTF-8?q?Krzysztof=20Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Vinod Koul <vkoul@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Yue Wang <yue.wang@Amlogic.com>
Cc: Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Jian Hu <jian.hu@amlogic.com>,
	Igor Velkov <iav@iav.lv>,
	linux-pci@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-phy@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org,
	linux-clk@vger.kernel.org
Subject: [PATCH 6/7] arm64: dts: amlogic: t7: add the PCIe A controller
Date: Tue, 15 Dec 2026 23:00:36 +0000
Message-ID: <20261215230037.460215-7-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215230037.460215-1-tanure@linux.com>
References: <20261215230037.460215-1-tanure@linux.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_150051_275337_5F1B307A 
X-CRM114-Status: UNSURE (   8.35  )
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

Describe the PCIe 2.0 x1 controller of T7 and its PHY. Both stay
disabled; a board that enables them must also give a DMA pool.

Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi | 39 +++++++++++++++++++++
 1 file changed, 39 insertions(+)

diff --git a/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi b/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi
index aacdd0db1ca2..bfae79fd4bf7 100644
--- a/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi
+++ b/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi
@@ -247,6 +247,37 @@ soc {
 		#size-cells = <2>;
 		ranges;
 
+		pcie_a: pcie@f5000000 {
+			compatible = "amlogic,t7-pcie", "snps,dw-pcie";
+			reg = <0x0 0xf5000000 0x0 0x400000>,
+			      <0x0 0xfe02c000 0x0 0x2000>,
+			      <0x0 0xf5400000 0x0 0x200000>;
+			reg-names = "dbi", "cfg", "config";
+			interrupts = <GIC_SPI 141 IRQ_TYPE_LEVEL_HIGH>;
+			#interrupt-cells = <1>;
+			interrupt-map-mask = <0 0 0 0>;
+			interrupt-map = <0 0 0 0 &gic GIC_SPI 143 IRQ_TYPE_EDGE_RISING>;
+			bus-range = <0x0 0xff>;
+			#address-cells = <3>;
+			#size-cells = <2>;
+			device_type = "pci";
+			ranges = <0x81000000 0x0 0x0 0x0 0xf5600000 0x0 0x100000>,
+				 <0x82000000 0x0 0xf5700000 0x0 0xf5700000 0x0 0x1900000>;
+			clocks = <&clkc_periphs CLKID_SYS_PCIE_PHY>,
+				 <&clkc_periphs CLKID_SYS_PCIE>,
+				 <&pcie CLKID_PCIE_PLL>;
+			clock-names = "general", "pclk", "port";
+			resets = <&reset RESET_PCIE_A>,
+				 <&reset RESET_PCIE_APB>;
+			reset-names = "port", "apb";
+			power-domains = <&pwrc PWRC_T7_PCIE_ID>;
+			num-lanes = <1>;
+			max-link-speed = <2>;
+			phys = <&pcie_a_phy>;
+			phy-names = "pcie";
+			status = "disabled";
+		};
+
 		gic: interrupt-controller@fff01000 {
 			compatible = "arm,gic-400";
 			#interrupt-cells = <3>;
@@ -624,6 +655,14 @@ gpio_intc: interrupt-controller@4080 {
 					<10 11 12 13 14 15 16 17 18 19 20 21>;
 			};
 
+			pcie_a_phy: phy@2a000 {
+				compatible = "amlogic,t7-pcie-phy";
+				reg = <0x0 0x2a000 0x0 0x2000>;
+				resets = <&reset RESET_PCIE_PHY>;
+				#phy-cells = <0>;
+				status = "disabled";
+			};
+
 			uart_a: serial@78000 {
 				compatible = "amlogic,t7-uart", "amlogic,meson-s4-uart";
 				reg = <0x0 0x78000 0x0 0x18>;
-- 
2.56.1


_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic
