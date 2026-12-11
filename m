Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75033606A31D
	for <linux-amlogic@archiver.kernel.org>; Fri, 11 Dec 2026 07:54:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=AQVamvfo;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=DcX3Z4XP
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=QySHUk0Wtt+AbIY4qW3+RvvGaLco+8n+cQnoV05VHFo=; b=AQVamvfoPvwdtcd2MlNQdcQXy4
	JHF9eTiAUdyT2lQTt0nv1rPQ5NryRt3CbP21h6cMoiPlqyJXgAaeXwb7tTOJI062XEZcUeJXENnWh
	kAO3ylWgQHwBrH42pU4ovkCioiUAN3GWzE2Ohz56iXX2dw31SCW9/854Sl5p5oHsh3AfiJ+hKmu4R
	L9Z+Rn+CsFe7UAjLwaKmV0npQgKmZNTW2rY7VabfxzH09IlhgXMYMFkEYf/cErhabSlc7ExBHj1BZ
	f6uYTyvYUHOogdmyl+wMhHjfl1KyUuntajhfEVPQAcRYPjf6uc8weomwFqPsVBfC6bt9cqw0wi1b3
	woWvyQ2w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbvSU-0000000Hakl-09zM;
	Fri, 11 Dec 2026 07:54:26 +0000
Received: from mail-wm1-x333.google.com ([2a00:1450:4864:20::333])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbvSM-0000000Hab5-1Qdd
	for linux-amlogic@lists.infradead.org;
	Fri, 11 Dec 2026 07:54:20 +0000
Received: by mail-wm1-x333.google.com with SMTP id 5b1f17b1804b1-4bc1c1fd5bfso5144255e9.1
        for <linux-amlogic@lists.infradead.org>; Thu, 10 Dec 2026 23:54:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796975657; x=1797580457; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7hr89yFt6FZZjkvgQiBg+Hojrtk5HapYcLmpFXVj2XM=;
        b=DcX3Z4XPKgxOEt2cWqxHcjDalFhO++bJ2iohlKSIm+AmR8mLdVRtqpIliw0mhAWYEb
         ze9NFwVWCDuzOFpNgmo26RFUf+STGAOXEFoASlXVNeD2Ze8xPeecV24lOBACdtIJJmq5
         PImK67J7MaCu2O4EnQU9jk6vSxY28Cp80yUKOsLhTQpnS/21i1iqMbtv4ijym7pJR0EV
         dSoffY6MNbry5y+88Rdvfyd3OWRGIXU2ARwVIXXd1+tDgS8k/2IwW681eRZuWnnQ4erM
         eyXQY6IOsusoj1SYW2Vm3TbftLWPBXtpId0o3VEyYGfJ6ms7vf/SkUmeczJ1lMn7c30/
         h7aA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796975657; x=1797580457;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7hr89yFt6FZZjkvgQiBg+Hojrtk5HapYcLmpFXVj2XM=;
        b=zuxLLK2Rics3Y6p7Hn3kc/7UP9Cw1pUxxWCii5P7mayobHC8ra72Z9i1VWb88R0+0G
         MQQwHQdBVxMETC9wUR4Od3mKD3dxeiChR/YNJcjwh1R+uBsed3XyFKKXgfgcmAnbgz9E
         SJqkUObRDBr1/dSUuxZmlwnnaCWRuYB2eiZCJYSqKburqIfJL8vcu8K4GkbD7CDXrnTi
         fP/BhjWnpL0EqU0Ay4Kgczbhpo2TDXcj2n9cy9+ekqSxsDjc8oSrxfPaGWb5lBARvV4D
         CC8V2ljNEgT0YlFXLisIHtTjpnYc7ZJkMrpD11g2KKohvnmrLHMxnJOPQCLiy3c/vvjX
         CTDw==
X-Forwarded-Encrypted: i=1; AL+hErGLq71lXjcBrCsJpeXaWA6lD7K1s7tuwpzvgwhvzmWLRBRVSgLeeJWy7uQISMVlxviehxmwppvZbr2eoemX@lists.infradead.org
X-Gm-Message-State: APuU4Z8OfMIWy2o27buIUrrs099T2j4LhW593+FUKB16qZuEZcBz2RIa
	7VMJfz3c9q8k1qZSnhySf/XkhyUHX9X+CW6G7JGl31HHSjJaM+vECE/tho+oLb0W10A=
X-Gm-Gg: AZFdTZdV+5ZQktfdevDQjmYpbTQqYMyaPmz1EibkSbZPelKNFfGWvRWhs4dAbgS1tgP
	I81NhUAWOK1jn3JLM1rjJHLXwd9vT8tOoYW3u8dFdBfkPDLyRX0YRNs67HIQx6j7s3RvvsJVj1C
	eh91JhbRaS+StPKumFJ4nrKmDZklhG3QzFRo3H5a4qsy78ct0I0f38h8ndcj89ftpAXPpH0KLmE
	OexNFwCg0CV6l7kUbKaKCGUXEPmTOGoyBc1Odwzw9N1XLgb5vX5p7/PTs4u+ynO8pZpxuOsYJp+
	vlUe8QkAgoXF6R83RHo3T/CnvevuZmKSfuIRG6QbW1UUUwrPcoDHaLAS38dVSQavAxiAbT9M2y4
	wxUa7VwBYYJKn/UjLZlB+pEcPiANL+aH1etUAaqhuhjx6fI+WvchkLAiNhNdqzDm4tKtSCmRVpJ
	7Ah2Aaq28hSg7BNfcaAvSsTcHSlPfT+3FYZ3F7fY/dHGO2tLLqtVYZaNJWwhT6hahxpeXlH7E/5
	Girwv720Abp9mUq+SSP0VEnNfPbRP72TLbinet2Uq2X1qGBIynZTzBvakhzrE+PcnxSVEVSR4gu
	v/aH7Ko+lV8BtlhtL/7ttluJFyzb65m4XIRku/nu1PAlNnqOaQlwnn8/OFTlkZ393YzvXbkoE+e
	86f6Fogu5Rlkyr9ibITNovYWJe47Jnpw=
X-Received: by 2002:a05:600d:2398:b0:4bc:1d21:f1ce with SMTP id 5b1f17b1804b1-4bc27a59149mr18522435e9.10.1796975656789;
        Thu, 10 Dec 2026 23:54:16 -0800 (PST)
Received: from macbook.tail959722.ts.net (host-95-246-144-141.retail.telecomitalia.it. [95.246.144.141])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc27a0df60sm19566785e9.0.2026.12.10.23.54.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 23:54:16 -0800 (PST)
From: Carlo Caione <ccaione@baylibre.com>
Date: Fri, 11 Dec 2026 08:54:05 +0100
Subject: [PATCH v3 3/4] arm64: dts: amlogic: s7: add the peripherals clock
 controller
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261211-upstream-s7-clk-dt-v3-3-3ec9796b557b@baylibre.com>
References: <20261211-upstream-s7-clk-dt-v3-0-3ec9796b557b@baylibre.com>
In-Reply-To: <20261211-upstream-s7-clk-dt-v3-0-3ec9796b557b@baylibre.com>
To: Neil Armstrong <neil.armstrong@linaro.org>, 
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org, linux-amlogic@lists.infradead.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Carlo Caione <ccaione@baylibre.com>
X-Mailer: b4 0.16.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_235418_389278_CA3F89A1 
X-CRM114-Status: UNSURE (   6.36  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-17.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add the peripherals clock controller of the Amlogic S7 SoC family.

Signed-off-by: Carlo Caione <ccaione@baylibre.com>
---
 arch/arm64/boot/dts/amlogic/amlogic-s7.dtsi | 34 +++++++++++++++++++++++++++++
 1 file changed, 34 insertions(+)

diff --git a/arch/arm64/boot/dts/amlogic/amlogic-s7.dtsi b/arch/arm64/boot/dts/amlogic/amlogic-s7.dtsi
index 79bfa03ced9d..d692b77acd32 100644
--- a/arch/arm64/boot/dts/amlogic/amlogic-s7.dtsi
+++ b/arch/arm64/boot/dts/amlogic/amlogic-s7.dtsi
@@ -162,6 +162,40 @@ apb: bus@fe000000 {
 			#size-cells = <2>;
 			ranges = <0x0 0x0 0x0 0xfe000000 0x0 0x480000>;
 
+			clkc_periphs: clock-controller@0 {
+				compatible = "amlogic,s7-peripherals-clkc";
+				reg = <0x0 0x0 0x0 0x49c>;
+				#clock-cells = <1>;
+				clocks = <&clkc_pll CLKID_FCLK_DIV2>,
+					 <&clkc_pll CLKID_FCLK_DIV2P5>,
+					 <&clkc_pll CLKID_FCLK_DIV3>,
+					 <&clkc_pll CLKID_FCLK_DIV4>,
+					 <&clkc_pll CLKID_FCLK_DIV5>,
+					 <&clkc_pll CLKID_FCLK_DIV7>,
+					 <&clkc_pll CLKID_HIFI0_PLL>,
+					 <&clkc_pll CLKID_GP0_PLL>,
+					 <&clkc_pll CLKID_HIFI1_PLL>,
+					 <&scmi_clk CLKID_SCMI_GP1_PLL>,
+					 <&clkc_pll CLKID_HDMI_PLL>,
+					 <&clkc_pll CLKID_HDMI_PLL_PIX>,
+					 <&xtal>,
+					 <&scmi_clk CLKID_SCMI_ACLKM>;
+				clock-names = "fclk_div2",
+					      "fclk_div2p5",
+					      "fclk_div3",
+					      "fclk_div4",
+					      "fclk_div5",
+					      "fclk_div7",
+					      "hifi0_pll",
+					      "gp0_pll",
+					      "hifi1_pll",
+					      "gp1_pll",
+					      "hdmi_pll",
+					      "vid_pix",
+					      "xtal",
+					      "axi_frcpu";
+			};
+
 			clkc_pll: clock-controller@8000 {
 				compatible = "amlogic,s7-pll-clkc";
 				reg = <0x0 0x8000 0x0 0x1e8>;

-- 
2.56.1


_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic
