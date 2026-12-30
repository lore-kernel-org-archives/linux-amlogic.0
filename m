Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D5AD606A688
	for <linux-amlogic@archiver.kernel.org>; Wed, 30 Dec 2026 22:31:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=DJrIyOlf;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=PKOWPRX5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=0mTFL+rRoqb69pcHgsI5laXVsoF66TuyxD7H3ugmVY0=; b=DJrIyOlf+DQyUU+5a48XcgqZqT
	9OPDM7RPcf3OajJNZ2Qr91a1l0iGBxy7pPva39kK2lYcek8z3nMcioMXdImFiVjzExGqd/1Lxs9xq
	+LCmfG97A3XxEkhE+U8TpWbPRMjn1lsBrxYY2QMfkhoYHclvPyL+luKaWrQYCEqXZDt0hOAbOybQo
	gfukFysj6O0cK7c2FuRFc8z1D8nqNYn1tn77Gb2hqcTa2EhD6rfvXxK8eGlDzlPLkcTWs/KA+AJ6p
	ZeU/PN8+i7yn66eLbunVeLHqVa768AKoj3JICNdgn58E9B9iZfG6XWefQrmvhP3mdEFDTiZ1lVCE/
	zNnobHhQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xj2Cd-00000006VMc-2LJl;
	Wed, 30 Dec 2026 22:31:27 +0000
Received: from mail-wr1-x434.google.com ([2a00:1450:4864:20::434])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xj2CB-00000006Urn-0OD3
	for linux-amlogic@lists.infradead.org;
	Wed, 30 Dec 2026 22:31:02 +0000
Received: by mail-wr1-x434.google.com with SMTP id ffacd0b85a97d-4ef78b685b8so6020685f8f.3
        for <linux-amlogic@lists.infradead.org>; Wed, 30 Dec 2026 14:30:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1798669857; x=1799274657; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UeCq96FkxmDGBzjB48C/hHmWaXCMYPw8LAaZF51ethw=;
        b=PKOWPRX5cZwpkKihbfF7jROz5axq/r+rD9oDy+WBHUkPJHxGMap1XkKe7gk9mu5RgY
         xYbP+49x12yt6o7xJVsq7xe5sDWPVO+hcwNRA6WnQniVUE3aJKsWsukrndOUrTD/WDZE
         D7rRC7WZUQWnI8qVqmTH0Iipy+C0sUwuK5wT4m6mM0HL+wxEDyE65+2X4vxl+ZQmnYoU
         7myzCMaUD7Ngl58VtdGXIB0m5eAKZwd1OW4kNayXtmxXQZjPBZc+SbVxvPEmlKYkJkRb
         sWzG4xFwTTEC1COcrnuMqafZ3sR8CLPmrta2L8Ox7q+1cIYILqEq4N7j0Pc3aC46SwFW
         daLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798669857; x=1799274657;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UeCq96FkxmDGBzjB48C/hHmWaXCMYPw8LAaZF51ethw=;
        b=AxjLVF1Fu5y1iTDRNXdfcATKebbvT11jmgH/8O75K/cgR+M5PCoKLK/WWA3nC6kFm1
         KYqTVdCY6QcIJYdomoCyx8n7du9+Ht9y0AKjSF5iD3N3jwILY/WD2yWoL3sCK9aKsqjm
         1SQJLvxCzxFa+Oo73OisEQbvbFy0wY7j/RFJYgcnWMRLUT7FfPvGly75iUICsFOUNDrP
         EH4wnW1+5HCjtvYnrLa5cBYU7qdSY3ATa99Cc/vKZ2LBQzzLulUoe34EabMvjezzMWmB
         DaMPKUCKz/VWFXamEYNWk6lOH1xq2IMflK/MC+O5F25QPx4Y8dIgZWU/KsvGhEw9HxDt
         7CyQ==
X-Forwarded-Encrypted: i=1; AL+hErGZ2LLseWgiWqUcKnRvtiL61LA8K5DByB4kPDIyETYVcBI6TNvXr6SMQVJ8NSCdVKPUjQAgSKXveBI7JRQv@lists.infradead.org
X-Gm-Message-State: AB4q+uElhvxAYBskNdAXNnokKIaYhH7V8qRKICQdqiMeAYS0sgsgUA4/
	+GTjOL/IA3diEtLvS6vy/6hnDfjJa1YZQs1MaR6vctTdf5c3SaJAkS7LHj/IDCfFCTQ=
X-Gm-Gg: AZFdTZfJDXAnLdb0nYRSAvZsuS+L7LsKv2c3lKTV6L819YX//UmCXEV8q8zLhzja6SI
	z5648jrdDA+X66u+Xitx7Pae9hcOXHRv5mG/qO5lk2LuGVaWV/ZHhlMh/al/jQRFIjZoVVWPM+m
	GegaINy5P9++oqb5o/dSNnVfNTXY+zlQhqnX/QiLtIMvy9WIdCaB0qBCYYY01W6BEwF78aEvDpO
	xDJgKZ6g9YfCirN623AAuRD6NFOKCBUwSe31U1G9J0PPhALybKbQesKY0+lID1MTTbRJqgIt9Q8
	JzDNL4BlH0OU2gfZMeHMyCOw8KCYfqyptyKFC3RrGw+n7TTaiu8shGPAmUn5/IfOyG5OGMsIBv2
	JdK5yToVZsVs2gF/lvixYvfFhoqwWawhTt1e9oVJxBEue5tUAMLiVrh7o4gCW9Gf7ZOB+Vh+gRn
	NK1e3Qri+eiQ2riNg1pze4nWyd0t9lxdZvAUKjaJ1MO2wUhoixBPgD2544+tq/eB0FQMF/NpbDG
	hwI0Wdn6kezrhMOOOvyakaSSVmONRgR6kLc4kVB8cdaX5Mdx7aUkpkNqzUo3v+YeoBb52YMUT8O
	KkT+Ta3OR22PmpEvQAI2hHFKNFLkASmhmZu81d3/BqKXsFRkHHDhoh59H9HUG4C74MUaLw==
X-Received: by 2002:a05:6000:240f:b0:4f1:5c53:aceb with SMTP id ffacd0b85a97d-4f15c53af0cmr26845237f8f.44.1798669857521;
        Wed, 30 Dec 2026 14:30:57 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f14e68a620sm44643140f8f.2.2026.12.30.14.30.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 14:30:57 -0800 (PST)
From: Jerome Brunet <jbrunet@baylibre.com>
Date: Wed, 30 Dec 2026 23:30:38 +0100
Subject: [PATCH v2 03/15] clk: return the rounding error from
 clk_set_rate()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261230-clk-ccf-range-fixups-v2-3-bfa55375deb0@baylibre.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2151; i=jbrunet@baylibre.com;
 h=from:subject:message-id; bh=aDxduL0HEUndMr1bfwQKlLHjWg6R3uNe/j5nyfaIDmc=;
 b=owGbwMvMwCW2VtK+WnvWU3HG02pJDNmmbZKrYp2lFS8wPOkTNJ5Sqj75wbXV/twnn6gW9ppNe
 zzFrFm3o5SFQYyLQVZMkaWGu1r8naTWl1nTdW7DzGFlAhnCwMUpABOZup3hf8Wn+XY7Vkbaf8j4
 q6VUlfnvVt8ST4k5cwtaNZKyuKSlGBkZ7mSVOk/U3MxW+yxIumDpFVHh+q0GMayMX2JXFko7X17
 DBwA=
X-Developer-Key: i=jbrunet@baylibre.com; a=openpgp;
 fpr=F29F26CF27BAE1A9719AE6BDC3C92AAF3E60AED9
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261230_143059_179621_AC592427 
X-CRM114-Status: GOOD (  16.57  )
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

clk_set_rate() first rounds the requested rate, and has nothing to do if
the clock already runs at the rounded rate. If the rounding fails, the
error is replaced by a rate of 0. For a clock at 0 Hz, this looks like the
current rate: clk_set_rate() returns 0 and does nothing.

Return the error. clk_set_rate_range() now also fails for such a clock, and
does not keep the range.

Fixes: ca5e089a32c5 ("clk: use round rate to bail out early in set_rate")
Cc: <stable+noautosel@kernel.org> # clk_set_rate() behaviour change
Signed-off-by: Jerome Brunet <jbrunet@baylibre.com>
---
 drivers/clk/clk.c | 19 ++++++++++++-------
 1 file changed, 12 insertions(+), 7 deletions(-)

diff --git a/drivers/clk/clk.c b/drivers/clk/clk.c
index 6f6ef93a6339..bb6b3aa6807b 100644
--- a/drivers/clk/clk.c
+++ b/drivers/clk/clk.c
@@ -2548,17 +2548,15 @@ static void clk_change_rate(struct clk_core *core)
 	clk_pm_runtime_put(core);
 }
 
-static unsigned long clk_core_req_round_rate_nolock(struct clk_core *core,
-						     unsigned long req_rate)
+static int clk_core_req_round_rate_nolock(struct clk_core *core,
+					  unsigned long req_rate,
+					  unsigned long *rate)
 {
 	int ret, cnt;
 	struct clk_rate_request req;
 
 	lockdep_assert_held(&prepare_lock);
 
-	if (!core)
-		return 0;
-
 	/* simulate what the rate would be if it could be freely set */
 	cnt = clk_core_rate_nuke_protect(core);
 	if (cnt < 0)
@@ -2575,7 +2573,12 @@ static unsigned long clk_core_req_round_rate_nolock(struct clk_core *core,
 	/* restore the protection */
 	clk_core_rate_restore_protect(core, cnt);
 
-	return ret ? 0 : req.rate;
+	if (ret)
+		return ret;
+
+	*rate = req.rate;
+
+	return 0;
 }
 
 static int clk_core_set_rate_nolock(struct clk_core *core,
@@ -2588,7 +2591,9 @@ static int clk_core_set_rate_nolock(struct clk_core *core,
 	if (!core)
 		return 0;
 
-	rate = clk_core_req_round_rate_nolock(core, req_rate);
+	ret = clk_core_req_round_rate_nolock(core, req_rate, &rate);
+	if (ret)
+		return ret;
 
 	/* bail early if nothing to do */
 	if (rate == clk_core_get_rate_nolock(core))

-- 
2.53.0


_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic
