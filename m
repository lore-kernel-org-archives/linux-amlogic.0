Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62755606A31F
	for <linux-amlogic@archiver.kernel.org>; Wed, 30 Dec 2026 22:32:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=M4SzFskC;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=bG/T4B82
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=pbhEchR+/Bn4qBrTOpJ1/ArtFcY90WoZtYrYk0qkuFM=; b=M4SzFskCPJHNVyX3Hjr+030VHC
	5VX5nCrFt4k0ar6SmudN+4YIF14h/XX9qxVZdBREc0caLFVkQqArNMXYNNvJpd/E0MyBhOaU2/3+m
	aHIqqmB8CoUIjchjFCtmHOJg8r4yFEbaG4fc+GBy4xmdZW7gC3z5ucFOddg9htKYBvOZwrIZWkMja
	gv4wVMFRS/xHw9AFvM2wcDtI0/U62yoCCnwYIsa3PCiRHqDu9F25UgB7dYYyDjFXYPo0xKD8OTH1F
	zMuSkpmEcNMAVOC0K0VlBhEWk907NLWDU61fELi4P0jhJW+FYsVjFu1dxqQuk6DSkh7l6axBqWZ4C
	jmXsDJDA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xj2Dw-00000006X0y-0F8u;
	Wed, 30 Dec 2026 22:32:48 +0000
Received: from mail-wr1-x433.google.com ([2a00:1450:4864:20::433])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xj2CS-00000006V6r-1YAS
	for linux-amlogic@lists.infradead.org;
	Wed, 30 Dec 2026 22:31:18 +0000
Received: by mail-wr1-x433.google.com with SMTP id ffacd0b85a97d-4f13c94e364so3446080f8f.0
        for <linux-amlogic@lists.infradead.org>; Wed, 30 Dec 2026 14:31:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1798669875; x=1799274675; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OuIBKxHP0uqZbEWnYShXtbqAhrmQZJ2fohpqudk5/jA=;
        b=bG/T4B82pkALK1/ymASBDFZ+xXO5RlH2X06lmwZ6VhQ7YxtWKRfZyEBuVwEH8Km61M
         s8ozl6E1B8IkLrkViUh8fDXn6z1yf2GqphatPrJ8PD04AS2na565qsHzZyQdxTn0SI/i
         Nvmsil3qy3upfdHnpyJTFuP4Tc4tymGu96QLt6jUKYx11Mjc6h46CUyQjAA8chv7jLkh
         0EYXumJrktSb42r0aA2LZ4c6N4+WZvjcAw1k1EpLdz/wJmwJOOU8beHRTqgB+ICz11/o
         +zRi2UtIoKKRsFCC1LznFCssqAUHalKuSJXccFX9b8LU5rHGyjkPZNNnAxnzUr9L93JY
         GSkw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798669875; x=1799274675;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OuIBKxHP0uqZbEWnYShXtbqAhrmQZJ2fohpqudk5/jA=;
        b=PfTT3dYyQYvpxyiwnNJdTpmZbUzG2YuxUhcEm7ICapBQxKfPEVKKTRXDr/cgm80sih
         7ZtU9oXIYQ1mWIlMvaQTlOT+QluLPztOV0gksVAh1cF+EdOODYoLZY+TOWxznCfbDacX
         n5ylxm6D/aiDrlNNVokNzchH4QdV08q9o/v7NOnvOfhdqxye+GmLe6C/d24P2CesIdMJ
         inNQ+4mDCskgTzsglj9agiqkqf/cTbf67zo77NSQ4nT5exgRAC0C6Cpv2XIzchGVNQqJ
         cnS2r+N0xExwobKOMVRfPg6Nrqqc4TOC6kCObyeT1FUyVwFM1cciaCLqjzfy3AC7Gj/b
         OBow==
X-Forwarded-Encrypted: i=1; AL+hErH611e+XWpUxieowRpnUWvI9dFGz8JV7fIwMYHPmphy70URQFnwuyJVq11JTOkA/6LobKgtJPeNtibe/dM0@lists.infradead.org
X-Gm-Message-State: AB4q+uGY36YN18S15kaxdkhsysJc6cBd7X2ydX033l2ZwMoQ2z1FspgN
	LKToRS1xdwHup5o4LgH8QilzravFogA5ZOennfo17dJaV3BQSPVcmJYH/yMjgo1DXeI=
X-Gm-Gg: AZFdTZeEWUwZ9DvWjaEPWx0hJ92UICmAqDOdPHOkaZKd8pCMjpdxK9grTySPr0xsi3d
	EQnFQbH7MNO+fMIW9+F4yb5JwMh2eAfw5nVQYFCtI1S4LRVD0VpE44bevjwmoxfKxEqFudnX1co
	ViOcjKtI+/elSq8PWMnYdfsqh9bN1IAGGbwcPCYTFI1MKBhI4ZH8JXlOaxcjraaDVO1juM9t1EA
	He7oYectwjiI0m4d8SremdmqEOgYT7tvv8gWlW1wXLlb/uq80MPybPUo3z6n5JJotFdP8uxP5XT
	d3AijEdx0tT6aMSnAL/KoMJPb0izGV4t4p0hjEn4gd7lZVFGrbVzD7uBw+kt5nEPp4bZWplduQA
	yKMy7BwMT8xXFsArNOWIfQPvw57i6QxUUDz7Q1Fi2/enKY6ao0wNw42sJkwFoy+FtOwbRqcNY4Q
	qIEq/YuAJOeKFacOXlEwJtAQYrt8DmuSdT2Q5Vsar9c/4xpn276N0Mb1P/BnjlttCP89d7EHwGB
	pyOytCDLQlNPw/WqpRoxO8ZZay41iA9xgnPxwwPtrQD1aP3T9muvVj9ylJuPFRuruZ0Y6BHpYni
	qSZuCNovHw0KDj34HAM4RoGoZAjWKPE/PeW3KiikYy+sLSNhkESYxJaFL+TCqubdoDgNx6g=
X-Received: by 2002:a5d:588d:0:b0:4ed:e0f1:11d8 with SMTP id ffacd0b85a97d-4effbcc1aabmr43612155f8f.27.1798669874721;
        Wed, 30 Dec 2026 14:31:14 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f13ddb8cb2sm48862307f8f.28.2026.12.30.14.31.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 14:31:14 -0800 (PST)
From: Jerome Brunet <jbrunet@baylibre.com>
Date: Wed, 30 Dec 2026 23:30:47 +0100
Subject: [PATCH v2 12/15] clk: rockchip: cpu: add determine_rate() to the
 cpu clock
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261230-clk-ccf-range-fixups-v2-12-bfa55375deb0@baylibre.com>
References: <20261230-clk-ccf-range-fixups-v2-0-bfa55375deb0@baylibre.com>
In-Reply-To: <20261230-clk-ccf-range-fixups-v2-0-bfa55375deb0@baylibre.com>
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 James Hogan <jhogan@kernel.org>, 
 Michael Turquette <mturquette@baylibre.com>, 
 Krzysztof Kozlowski <krzk@kernel.org>, 
 Marek Szyprowski <m.szyprowski@samsung.com>, Ulf Hansson <ulfh@kernel.org>, 
 Sergio Paracuellos <sergio.paracuellos@gmail.com>, 
 Heiko Stuebner <heiko@sntech.de>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Kevin Hilman <khilman@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, 
 Kishon Vijay Abraham I <kishon@kernel.org>, 
 Linus Walleij <linusw@kernel.org>, Tomeu Vizoso <tomeu@tomeuvizoso.net>, 
 Tero Kristo <t-kristo@ti.com>, Russell King <linux@armlinux.org.uk>, 
 Chanwoo Choi <cw00.choi@samsung.com>, Jian Hu <jian.hu@amlogic.com>, 
 Yu Tu <yu.tu@amlogic.com>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, 
 Miquel Raynal <miquel.raynal@bootlin.com>, linux-clk@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-rockchip@lists.infradead.org, linux-amlogic@lists.infradead.org, 
 linux-doc@vger.kernel.org, Jerome Brunet <jbrunet@baylibre.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1820; i=jbrunet@baylibre.com;
 h=from:subject:message-id; bh=M3jvfqL5tY1POdq3EG8RIwf0KVwB4QBBG6OfBCFN7DQ=;
 b=owGbwMvMwCW2VtK+WnvWU3HG02pJDNmmbVL2Betv+yXOL71a2bZAwXIjz9x49r5/dhqqH2pU5
 Z58zN7UUcrCIMbFICumyFLDXS3+TlLry6zpOrdh5rAygQxh4OIUgIloajD8D72m2rh/Z89kgZrT
 4bd33alYt66k6ofFhpURCw7/OP5CqIbhn1G5oLL4lP7wK0fdeXPTuO82fljlIrNtDVvcmkftc9u
 7uAE=
X-Developer-Key: i=jbrunet@baylibre.com; a=openpgp;
 fpr=F29F26CF27BAE1A9719AE6BDC3C92AAF3E60AED9
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261230_143116_473821_6249746F 
X-CRM114-Status: GOOD (  16.83  )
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
X-Spam-Status: No, score=-18.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The cpu clock has a divider, but it is only used while the PLL changes
rate. After the change, the divider is set back to 1 and the clock runs at
the rate of the PLL. The framework cannot know this. Add determine_rate()
to request the same rate from the PLL.

If the PLL already runs at the requested rate, it does not change and the
divider is not set back to 1. The bootloader may have left another value.
In this case, return the rate that the clock really has.

Signed-off-by: Jerome Brunet <jbrunet@baylibre.com>
---
 drivers/clk/rockchip/clk-cpu.c | 21 +++++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/drivers/clk/rockchip/clk-cpu.c b/drivers/clk/rockchip/clk-cpu.c
index 8abefb17e853..22513aa00a96 100644
--- a/drivers/clk/rockchip/clk-cpu.c
+++ b/drivers/clk/rockchip/clk-cpu.c
@@ -91,8 +91,29 @@ static unsigned long rockchip_cpuclk_recalc_rate(struct clk_hw *hw,
 	return parent_rate / (clksel0 + 1);
 }
 
+/*
+ * A rate change of the parent leaves the core divider at 1, so the rate to ask
+ * of the parent is the rate asked of this clock. Without one, nothing changes
+ * the divider: it still applies if the bootloader left one.
+ */
+static int rockchip_cpuclk_determine_rate(struct clk_hw *hw,
+					  struct clk_rate_request *req)
+{
+	int ret;
+
+	ret = clk_hw_determine_rate_no_reparent(hw, req);
+	if (ret)
+		return ret;
+
+	if (req->best_parent_rate == clk_hw_get_rate(clk_hw_get_parent(hw)))
+		req->rate = rockchip_cpuclk_recalc_rate(hw, req->best_parent_rate);
+
+	return 0;
+}
+
 static const struct clk_ops rockchip_cpuclk_ops = {
 	.recalc_rate = rockchip_cpuclk_recalc_rate,
+	.determine_rate = rockchip_cpuclk_determine_rate,
 };
 
 static void rockchip_cpuclk_set_dividers(struct rockchip_cpuclk *cpuclk,

-- 
2.53.0


_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic
