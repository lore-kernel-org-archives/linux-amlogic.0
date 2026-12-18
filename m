Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D79D606A336
	for <linux-amlogic@archiver.kernel.org>; Fri, 18 Dec 2026 19:05:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=eVSZWLC+;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=c1GXfq9I
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=m1nNUOt1io1tyBnAWNMfqd3hgHGCtK87QCW8xLvHtPQ=; b=eVSZWLC+01D2Mel0l22VmYjJZe
	KVsKj/YIVKCW5k4o110sU+UyYsT8Qm9gkGQ/hRYLAwPOaAaNeUfkHTMABCpW2pD00rY0zvPMl7z91
	luqz4Q8stz2BTS1ECKLqxNVgL1HfCye4mGTMtKg4X6nEm/KQ6QZWEQ3h6NmHC6qYo6HNL3Ak3YFf8
	yL3iedG/Qla9/lI6UJVeG4sNSydS/BypBoLxgLUapAiaFtUVGMDmhkb2bFRcxPpNH07nnZ/slpHaD
	ZhATJKEZJ5WcJ1IU8XA6vTBLUe+GEbH2ouhyxi9G0Ia2Wdr8YB58JbVgiTGM1hOEw+mu3F/z9nXy+
	03rtzwcQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xedH9-00000003TaU-3elU;
	Fri, 18 Dec 2026 19:05:55 +0000
Received: from mail-wr1-f54.google.com ([209.85.221.54])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xedGj-00000003TBZ-30FF
	for linux-amlogic@lists.infradead.org;
	Fri, 18 Dec 2026 19:05:33 +0000
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4b52fcb410dso758522f8f.1
        for <linux-amlogic@lists.infradead.org>; Fri, 18 Dec 2026 11:05:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797620727; x=1798225527; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=w2Y3doJVfmhFPS5/zOhj2J57zdUMDsmGDkXdFSjrgpE=;
        b=c1GXfq9IfIqXua0ZQZJ1GpG6xt1gsDx/a8UJk6XaQ8CWuHqQEAZj9qLb8Il2zP5P4+
         Bai2L/anxpaFNDH/R3bo0IUIca4Y5zFO+4zuR2qBFPKMjDj7cD1NZCqY1kpIJ4YV+QQp
         NyYlH7GRYtCgz3MLlxLw/Gim11at1KTQiYzRJBJR5qNbnJj6txBngTOw8xOR0uS3DNBh
         AAYpkAhQqZsHrgKxRMasXkppDd81k0MPsm3cvexSyrOp+Nz7EnCflrNBS8QPrbd1Ww+2
         Ox6ILqvyd3Z7oO0lua9oK0dWpEbiG8n77vW15JO9BlqWWjUAg1FoHwVwBZDfy6iS9CTa
         JaRg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797620727; x=1798225527;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=w2Y3doJVfmhFPS5/zOhj2J57zdUMDsmGDkXdFSjrgpE=;
        b=NX5XrgkIPIWX5ULXkONOuayVGlfuwSy3/MHKkAFY1FaCbaQ6p5TFAjOcfwNB7zLh8e
         sBdExid4jbds2sOaM0bdJbxmoztocwM1Ak7kW3PxmKncZv7qbkH0DghZ9wEipRXNbjme
         deoMltXT+FGy5arn+E5bYHkW7y7maWd75htbej1pamH9ZcZrz5MAukot2LA3xc9RTLnT
         lD6MMy03bY4emMNSa29akZoY0+UiNhnyrKes928o+yhnlJp9sKgQ0ObvQlI3JRRl0c3r
         rWlhYcDvZU25ZL/XjiyPg5q5ataUQVFn2cY5nt4sE8+iF1mGqxifDIa2qdWOM/tcVYh3
         WWyA==
X-Forwarded-Encrypted: i=1; AL+hErHcbMS9U71cb1R+BLCkthOAFSxodrgDiDaW990M/8UYEuQCSkGskRBTrpRB1Ob+QAnE0p0hYY6sC36o+3kR@lists.infradead.org
X-Gm-Message-State: AB4q+uG/75cPHHeKVIjhAcd2qtpgcUDnRgt7b7PoNeUSCwdUzMBjJTP4
	8EpH9FFh79xwDoFqo/m9CICDJYLH80Q/7bzWhswmg+QnAgqr5SO/I3lDXVYGjHeSzxU=
X-Gm-Gg: AZFdTZdyAEmVLCZg7IM6Zbx3WmjHvgpmV33ip/qXWqY4R1vdgMOqgdzM/Vwqu6vDzop
	P09QIZj7ibRahWGIbNyG0ssPG7cCxqMpIptTF5Qm5MIrfrP/Ae31Iem8cizwcL1EkC8TSU85r9M
	67WShuEt/R/yI6woIieXztCWi4wP4V9tpQMFF7fHRzD7NrDoe6yeD+lTs42E/lfv+ebByM+YRfv
	BNXPoylCikbdqmcgyYuZvA26FTkgooHVCVAkMVYrnPCATHJUkP9PIOiTjPdpCeT1Wb9YOIaLXFm
	+wih0jqWMU2GwqrSQwFgjTiYKh9EgiCzA9kwYmZ9jG0KMlsuzvrqHipWizZcOgljVm6OR29Wpoh
	nMlU6hj81v5U1yx7H+gIbrxl1z4/BmJ/20fJZkpesqCmR2UW0HaRzQxhvIgSLxHj3X0Injaeq53
	PpYPPzjFDYymTptqbSygClEVG9H3RWmZpQT2bbs4KCunN9jHcb94Hih/LlmqvIVsfPSheOZRqHP
	im+0Oajfnb6CvFSSkxdnqckhUZ5+PprQ+26zTJHEayUidxNuk1b5rQlCqxJVR5JpZu4Rp7gimnL
	RjvkvU5PDCOthVhwO6HG8Aq9MtclMU5qFg4CWYLMyYHyA56OV1A08GwqfxPrnSDisoMV1w==
X-Received: by 2002:a05:6000:1841:b0:4b5:7aed:6812 with SMTP id ffacd0b85a97d-4ee5041dc40mr1801336f8f.4.1797620727500;
        Fri, 18 Dec 2026 11:05:27 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5b89e60bsm20254818f8f.11.2026.12.18.11.05.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 11:05:27 -0800 (PST)
From: Jerome Brunet <jbrunet@baylibre.com>
Date: Fri, 18 Dec 2026 20:05:12 +0100
Subject: [PATCH 6/9] clk: ralink: mtmips: drop the recalc_rate() of
 peripheral clocks
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261218-clk-ccf-range-fixups-v1-6-3c515a04a7f4@baylibre.com>
References: <20261218-clk-ccf-range-fixups-v1-0-3c515a04a7f4@baylibre.com>
In-Reply-To: <20261218-clk-ccf-range-fixups-v1-0-3c515a04a7f4@baylibre.com>
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, James Hogan <jhogan@kernel.org>, 
 Mike Turquette <mturquette@linaro.org>, 
 Michael Turquette <mturquette@baylibre.com>, 
 Krzysztof Kozlowski <krzk@kernel.org>, 
 Marek Szyprowski <m.szyprowski@samsung.com>, Ulf Hansson <ulfh@kernel.org>, 
 Sergio Paracuellos <sergio.paracuellos@gmail.com>, 
 Heiko Stuebner <heiko@sntech.de>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Kevin Hilman <khilman@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, 
 Miquel Raynal <miquel.raynal@bootlin.com>, linux-clk@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Stephen Boyd <sboyd@codeaurora.org>, 
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org, 
 linux-amlogic@lists.infradead.org, linux-doc@vger.kernel.org, 
 Jerome Brunet <jbrunet@baylibre.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1230; i=jbrunet@baylibre.com;
 h=from:subject:message-id; bh=Kr7H2H0WQ3BIo5cYWOBUFJUMzEfW6d+1eWrpPHFVNrw=;
 b=owGbwMvMwCW2VtK+WnvWU3HG02pJDNmqza8aUl5dDeztef3n06eVDaILXyfFbba/ZLl+d03Wu
 sdaUsrlHaUsDGJcDLJiiiw13NXi7yS1vsyarnMbZg4rE8gQBi5OAZiImwAjw82DexTvm2mH/Knz
 ZJjmYMeUlyjA09oaZvkp7IB8VYXmV0aGe3ziKerZkTkMmx5/eptSkrrlwlKj7V6SE0RuzggJEdF
 mBgA=
X-Developer-Key: i=jbrunet@baylibre.com; a=openpgp;
 fpr=F29F26CF27BAE1A9719AE6BDC3C92AAF3E60AED9
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_110529_849268_D760E5DC 
X-CRM114-Status: GOOD (  10.25  )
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
X-Spam-Status: No, score=-18.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The peripheral clocks have CLK_SET_RATE_PARENT and no determine_rate().
The framework handles such clocks as pass-through clocks. This is
correct only if they run at the rate of their parent.

The recalc_rate() of these clocks returns the parent rate, but the
framework cannot know this. A clock without recalc_rate() runs at the
rate of its parent. Thus, remove the callback.

Signed-off-by: Jerome Brunet <jbrunet@baylibre.com>
---
 drivers/clk/ralink/clk-mtmips.c | 10 +---------
 1 file changed, 1 insertion(+), 9 deletions(-)

diff --git a/drivers/clk/ralink/clk-mtmips.c b/drivers/clk/ralink/clk-mtmips.c
index ef0e14f25a32..d5d9fff3a9c6 100644
--- a/drivers/clk/ralink/clk-mtmips.c
+++ b/drivers/clk/ralink/clk-mtmips.c
@@ -132,15 +132,7 @@ struct mtmips_clk_factor {
 	struct clk_hw *hw;
 };
 
-static unsigned long mtmips_pherip_clk_rate(struct clk_hw *hw,
-					    unsigned long parent_rate)
-{
-	return parent_rate;
-}
-
-static const struct clk_ops mtmips_periph_clk_ops = {
-	.recalc_rate = mtmips_pherip_clk_rate,
-};
+static const struct clk_ops mtmips_periph_clk_ops = {};
 
 #define CLK_PERIPH(_name, _parent) {				\
 	.init = &(const struct clk_init_data) {			\

-- 
2.53.0


_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic
