Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33B7F606A31F
	for <linux-amlogic@archiver.kernel.org>; Wed, 30 Dec 2026 22:32:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=GY1SkMd/;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=UQGjgYkn
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=xZPS9khNCBaab6gq4+NLPCuRsBz0uXAy+ieMCZP0miI=; b=GY1SkMd/6AVj4IW0d+MCOPpR3n
	Pmbgo7vYFB5Uidjw0f8i586Vq7YJX1eMjiSqGm6P02kFedm+By/Q0fj9a7n9rFjJzJAG7fGnG/q+S
	0797Xp3VE8NdglZbPq5UCL4sVnIJhtJFrT/WqKHEHFCS01/PDk3epbYGqxADcyWzZKcI9/PNxZSUE
	Sh16b57TEI17SkGTEVryEM2Vg0aq/bsW+G0Wplmep0rWB5YjkLdC4kqIQls+C1gSeotbNBamW1k4F
	NPgEQR8R8vDte4NBekUZwkDCxAiDBVZyO8nkbaay1ZyTwFYSJI3jQ8emDLrK+OlAqlQ7SwK2DAuF3
	Ap2buliw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xj2Dy-00000006X3Q-2R4Z;
	Wed, 30 Dec 2026 22:32:50 +0000
Received: from mail-wm1-x329.google.com ([2a00:1450:4864:20::329])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xj2CT-00000006V8I-2G8C
	for linux-amlogic@lists.infradead.org;
	Wed, 30 Dec 2026 22:31:20 +0000
Received: by mail-wm1-x329.google.com with SMTP id 5b1f17b1804b1-4bdc09f8e68so66790155e9.1
        for <linux-amlogic@lists.infradead.org>; Wed, 30 Dec 2026 14:31:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1798669876; x=1799274676; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lpZrtEdFKSum5RzT+1nPBHEsUFRTcFBSqtpTYH61z70=;
        b=UQGjgYknAN8j4mBDvrHtcPdZRjlDOZwJ/OcsActo6Vi4Xo3er58BkGAi3+aqQE9uN0
         S8qHtZThOIWoFJPS4cRKyTjimBH6k6e27iocN5FpREtPtrvrgeYGoV6t4r9xDgQ9XJ6g
         DsT8hKqw71n5UvvjGlYBw5/p6rqMVk4xsU5BkPyeuKN5qun9wnL15ndmQEnx/wDpsbmm
         Epe87WoBnmkkiTe0yhCHNIvX37jIaOafhlMU9CJKClHkdvrnGm3K6q3StqFneD7+RTgV
         vrz1Ob0tZ1M0dpdzZmAKMNgspoA3N9Yi5khEAQVMouo5tT3KCLF9ckwn+tQLtt7C/qlv
         L/ow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798669876; x=1799274676;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lpZrtEdFKSum5RzT+1nPBHEsUFRTcFBSqtpTYH61z70=;
        b=pMHpBWfuTzOgiIbZKbG2UabZPD+0BQDwC8YfrXBqAE9KcFeSHceX8sBNpV1FA/qe6h
         aGm0J2Ag4ZAa2HagMKJB9HUJOLXaNqaJg739Af8oaRMRIiZg8//QLT8Sh2L+JxM4oLA4
         7E4JciDKHqS84RNV8ZEx7Tvsh5/31qgHZmLHAXp8xfbUKe8rxeRjKLq/bk0TuENNmkfU
         N/jJWiW6I+x5mAat2VB4I+FRCCir2O7WRMjjX52s/lBoMLNCOywcu79sdUsFLEaizSGK
         RA7acPk+5hU+iX4RkmX1++opKR/LOXm5X0d9unnsW4iDfguzYJPTHy2LmLWwlzO4vswH
         28lA==
X-Forwarded-Encrypted: i=1; AL+hErFAMKr2dDAMQN3TGzGMDc/V8C8VUKQGWBaEy7ivrhuEYX67fWidjlvpk4xvEyNygjLPIJ6QlkdaHzakLs9n@lists.infradead.org
X-Gm-Message-State: AB4q+uF7NG58xN4+wYgND7uy/Cb/xXcKa5LlBX86hVi1bRAvfJNo425g
	HZceOwD18bs7HmZ/oMr7O0iQVn5hb4IpeNt5wa1rZ+BdV6JQXp+yFgL+h1Z0xY1F1t4=
X-Gm-Gg: AZFdTZfLafADWOU96+H0B9sUc/oQrPuKxUTPK/jLTvZFfaKrjihZrEiebcnromP4eyy
	wwzhdtg8fZ0AMzdTBiShaSl66p1fCOvFyNNTyBpopEIyLClrXfQ6vaKaD9Ismjqt9YAEKcIMqCb
	bn0t7w68vNKbTe+slacmTaxrT5We8c8HkpzG96zHBnN2yTtzfxeEttJmMQDqd+hAbWO6cDLl2BD
	PbDh67k8PZjtHRfFOQyj9TA2Tz2II33f3/TMkrJxc0h6EJNCyYSF0nN8j6LQWVf16CwmeWouH3u
	Fhk4oGCgZgJx0aZHhwZxr8Rm9ZFwSckl16EFW2+8JG3jqJSHVsh2BC5SkfWkHQ6hcipXVe/Nt9z
	OsLi8RsOPbPA9UO0vgMxrGw5xcoS+mMnVACacojOPo1Nxb3lH/w0Vp3gFy8uwDd5Sicf3jmGOwU
	D9QSpByxu7JZrpcwrGZj5k1qPjPVaHmXUfTeJpXrXMQXmjpRlq+4FfR5YO4jy73GK2CVSmCq8bC
	nj3Ss/84Y4veKtXN227qw8h1gj/kEJH6cyYGa6WmA5H/1El9/Ic0GxCZsKuvgLEBdPukt0Apnzz
	CyHXBoJmCPwUDDhAORtrfgnUTcpB7M+5/ujOYusy+DVVQOqudzrca8iXLtyiIOp/JOMIPGE=
X-Received: by 2002:a05:600c:8715:b0:4bd:84ee:f6c7 with SMTP id 5b1f17b1804b1-4bdcf8be67fmr415994015e9.29.1798669875963;
        Wed, 30 Dec 2026 14:31:15 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bf2a0125d5sm516902865e9.0.2026.12.30.14.31.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 14:31:15 -0800 (PST)
From: Jerome Brunet <jbrunet@baylibre.com>
Date: Wed, 30 Dec 2026 23:30:48 +0100
Subject: [PATCH v2 13/15] clk: meson: drop CLK_SET_RATE_PARENT from the
 read-only vid_pll_div
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261230-clk-ccf-range-fixups-v2-13-bfa55375deb0@baylibre.com>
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
 linux-doc@vger.kernel.org, Jerome Brunet <jbrunet@baylibre.com>, 
 stable+noautosel@kernel.org
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=2313; i=jbrunet@baylibre.com;
 h=from:subject:message-id; bh=za/aexUIFQQ4nfaZYOjwLW+HKJyT40GLI/XjpTJkyyM=;
 b=owGbwMvMwCW2VtK+WnvWU3HG02pJDNmmbVJW/OY1784//Pnr2mqD7dfEzjP0vma6ffiuq7GGA
 R+vRKdmRykLgxgXg6yYIksNd7X4O0mtL7Om69yGmcPKBDKEgYtTACYix87wP9SmOrOtYf7BtvQ5
 LGtFDK77LGnJmHxhhYyC/L+vDq8M1jH8r1txf1Z258pnGQrTsz4ybF62dV6T836tt1nXnr/dayS
 5iBUA
X-Developer-Key: i=jbrunet@baylibre.com; a=openpgp;
 fpr=F29F26CF27BAE1A9719AE6BDC3C92AAF3E60AED9
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261230_143117_635813_7068F1C9 
X-CRM114-Status: GOOD (  13.38  )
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

On GXBB, GXL, G12A and S4, vid_pll_div uses the read-only ops and has
CLK_SET_RATE_PARENT. These ops have recalc_rate() and no
determine_rate(). The framework handles such a clock as a pass-through
clock and sends rate requests to hdmi_pll without change, but this clock
divides the rate of its parent.

Remove the flag. A rate request no longer goes to hdmi_pll through this
divider.

When read-write ops are added for this divider, they will need
determine_rate() to use CLK_SET_RATE_PARENT.

Fixes: a8080f247bcd ("clk: meson-gxbb: Add video clocks")
Fixes: 085a4ea93d54 ("clk: meson: g12a: add peripheral clock controller")
Fixes: 57b55c76aaf1 ("clk: meson: S4: add support for Amlogic S4 SoC peripheral clock controller")
Cc: <stable+noautosel@kernel.org> # not a problem in real life
Signed-off-by: Jerome Brunet <jbrunet@baylibre.com>
---
 drivers/clk/meson/g12a.c           | 2 +-
 drivers/clk/meson/gxbb.c           | 2 +-
 drivers/clk/meson/s4-peripherals.c | 1 -
 3 files changed, 2 insertions(+), 3 deletions(-)

diff --git a/drivers/clk/meson/g12a.c b/drivers/clk/meson/g12a.c
index beed610e4a82..9f872f5ce392 100644
--- a/drivers/clk/meson/g12a.c
+++ b/drivers/clk/meson/g12a.c
@@ -2760,7 +2760,7 @@ static struct clk_regmap g12a_vid_pll_div = {
 		.ops = &meson_vid_pll_div_ro_ops,
 		.parent_hws = (const struct clk_hw *[]) { &g12a_hdmi_pll.hw },
 		.num_parents = 1,
-		.flags = CLK_SET_RATE_PARENT | CLK_GET_RATE_NOCACHE,
+		.flags = CLK_GET_RATE_NOCACHE,
 	},
 };
 
diff --git a/drivers/clk/meson/gxbb.c b/drivers/clk/meson/gxbb.c
index 2d5128c0bf9e..fb172afdb122 100644
--- a/drivers/clk/meson/gxbb.c
+++ b/drivers/clk/meson/gxbb.c
@@ -1902,7 +1902,7 @@ static struct clk_regmap gxbb_vid_pll_div = {
 			.index = -1,
 		},
 		.num_parents = 1,
-		.flags = CLK_SET_RATE_PARENT | CLK_GET_RATE_NOCACHE,
+		.flags = CLK_GET_RATE_NOCACHE,
 	},
 };
 
diff --git a/drivers/clk/meson/s4-peripherals.c b/drivers/clk/meson/s4-peripherals.c
index 0d275628e78f..be0a5b368938 100644
--- a/drivers/clk/meson/s4-peripherals.c
+++ b/drivers/clk/meson/s4-peripherals.c
@@ -659,7 +659,6 @@ static struct clk_regmap s4_vid_pll_div = {
 			{ .fw_name = "hdmi_pll", }
 		},
 		.num_parents = 1,
-		.flags = CLK_SET_RATE_PARENT,
 	},
 };
 

-- 
2.53.0


_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic
