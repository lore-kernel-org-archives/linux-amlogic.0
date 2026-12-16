Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E334606A320
	for <linux-amlogic@archiver.kernel.org>; Wed, 16 Dec 2026 16:13:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=izGIxL32
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=B/kGpEvJrKUbMYFLIX8OuTfwAvN2MoCJxBHbuZPd8sE=; b=izGIxL32IHxUtg1O+xFP00WhIY
	huybOG4FSf/jopZnGoXGfaTn5asuvfwHLRgQcA+fF0kuM3SjgPnPFTEAow9lcXQwyXdZ46M+5uLga
	hN1896aRlfuBxUDeJLK+JF+o2fqBcTkhIsDVAKST+v++jso+Tc22XbF5m/jivKOPe4Ekr++EoAACs
	7h/woJkYEpiiOUEOR6N5YfxBbxqhrbguhCmkGTIMlYft3BgfmxJKZbd+D95QSKDCLZrqzaXBu8kli
	JqNsOYtjFIM2qfvxQPwqe8Zpy/t2QeVmiElxDc01Uv2116rEhbvbMwKX0vbxMXF5WHgIdDSDoaFPx
	mG2ad8kw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdrcv-0000000EKGP-4Bml;
	Wed, 16 Dec 2026 16:13:14 +0000
Received: from mail-wr1-f53.google.com ([209.85.221.53])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdrco-0000000EKAv-3Ejp
	for linux-amlogic@lists.infradead.org;
	Wed, 16 Dec 2026 16:13:08 +0000
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-491846221ffso1542748f8f.3
        for <linux-amlogic@lists.infradead.org>; Wed, 16 Dec 2026 08:13:06 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797437585; x=1798042385;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=UlibIamAEI7F+rUK+O4rmmzr38tGs0CKvqXfVEOYTwQ=;
        b=p3vrf/LHCBXfTkWv6Yn432LhBppzksD2UWYg8CQb/a0tOfxILYhibsymIpp2kpB5YL
         n/qonqzF95Z/PHeCVyiNmS6RCKrcHppR1u4udIHx04fHedERMK2agAemgOqCAeEh+HLu
         dRuUlFfMGg39Xoaj9EMUUyBxY6HeHgSRXAJh/AWHmZqL2NkNzjeq9W1TeMQRQ2DTZWNi
         BDiMaUWq2/2j1GR6Zkb29Ni7i8Qryt7Ey8v6MBMeWP6U+SDrUGsif9UFLvFhZJrg6VOE
         +ZgerRhyc368eJMkqkTAxNbeXXe+SPfgRHFli3e94ttJddJtbv5j4YwFb5Db8WcSAwmd
         0ZMA==
X-Forwarded-Encrypted: i=1; AL+hErEXN65wY//ZBFosbC6wDA+J7fPAP9lWDLHrjYpeyBXJFgumNDNYpHIdHkhjA/kyeUV0wbnHf6mTvmr3onVN@lists.infradead.org
X-Gm-Message-State: AB4q+uEj0wnIYcYuNUOtTrVkNdVo3XOv7HmywTyCXH61y7Qy7OPdecGX
	vPnJxHl5bWLvviE0TFZefqUmyQ2T08OkMrKzhyM3AgAcqwseoFF2abQS
X-Gm-Gg: AZFdTZcZt/axObn4mdvQhoOgRn9UPP2O8Jqh8z/5frVWRlQ3l+xcrmpXctzUHkbXmsX
	nOQVd7UhXenBR9H8BOBDGzYc3giZ8x5bWeFlPKbNDIiLxGyG8Vbi81XjRrXAscw+HPUoQd85wQp
	KHcxgYLVkaVg1FkTY1jSGbkteitUeQZM1+rWjFPsI8qAOotrJQZZOGjSASSTevn5DJjaLEuYIj7
	A8+vVGR5cnfvqUO+Agryk3M6y5CLGt4sJWwj5c9smyXDC0+GKjpT7+hEkHb+gB6ec5o0/1Y/A46
	YFdjqNrRmSzl64MloLGnppJnKYFkm5qIVnfFFEEXsn7JU1Uir8f16F79qEawaAtERe6HcpyZgUB
	nN971dtczGNE4wjeDEroLbqdVBFnpz+RWcZEFrTbV2/2XoUKF3z2BYpvIhucNgWEOYEhIUE1buj
	SbR4bsOu4I/Qi/bdsluXO9kesgKvA1Ixdi69UZyi0ktp7Hb+1GO7KL1U0rAXsBOyJcJBovqVuIV
	V5SAi5Ydddgbql//ILECSWKIcVFsiQbTeRCV+T9m1nqGIgg1rT+anZlr6Ej0dBwCldMv+6hLEY+
	lhtvldj2JFP/ET3I04UgQC52JYBFUPkkewky/8UOud2hUD5B6IvxAVPPLQRMzVvVQJPCnb8YB12
	e+YXW2AMo8ge4Yl5UDiHnWRXYcJRvVHtjBBZi5hNB05X++UI=
X-Received: by 2002:a05:600c:4e88:b0:4bd:828c:22fc with SMTP id 5b1f17b1804b1-4bd92c7787emr59921455e9.3.1797437584467;
        Wed, 16 Dec 2026 08:13:04 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8968fc11sm146677675e9.0.2026.12.16.08.13.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 08:13:04 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>
Cc: Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org
Subject: [PATCH 3/3] arm64: dts: amlogic: t7: add the clock measurer bus clock
Date: Wed, 16 Dec 2026 16:12:58 +0000
Message-ID: <20261216161258.1715473-4-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216161258.1715473-1-tanure@linux.com>
References: <20261216161258.1715473-1-tanure@linux.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_081307_120656_F6E512A9 
X-CRM114-Status: UNSURE (   7.60  )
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
X-Spam-Status: No, score=-18.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The clock measurer node has no clock, so its bus clock gate is turned
off at the end of boot. After that, every clock in
/sys/kernel/debug/meson-clk-msr reads 0 Hz.

Fixes: d0a92020bb87 ("arm64: dts: amlogic: t7: Add clk measure support")
Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi b/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi
index aacdd0db1ca2..a44fdab1cd97 100644
--- a/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi
+++ b/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi
@@ -738,6 +738,7 @@ pwm_ao_gh: pwm@32000 {
 			clock-measurer@48000 {
 				compatible = "amlogic,t7-clk-measure";
 				reg = <0x0 0x48000 0x0 0x1c>;
+				clocks = <&clkc_periphs CLKID_SYS_MSR_CLK>;
 			};
 
 			pwm_ab: pwm@58000 {
-- 
2.56.1


_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic
