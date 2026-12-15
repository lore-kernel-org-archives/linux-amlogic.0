Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC276606A332
	for <linux-amlogic@archiver.kernel.org>; Tue, 15 Dec 2026 22:40:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Rd0uOKV9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=5SThOj8TR76TRLZVFQslKQ2L7YPfAXgNguCtob9gyHg=; b=Rd0uOKV9jzqR8x0FXb1qA+hYtA
	o/fehIoFR2z147A/xueU6fzFxakrpbeMI5UVKNgfbj+8Yvu2oyFeunBgL5bEa+qJ37vcn2UnD9L8W
	dW7ZF/oJtZAUQe4kEGVNy48wP5hQqCcHYKM/BKRCuff70uBH2qTwF9pElCQU+ir5TPdCuI19PdrlU
	6OVRIYD6iioKbb6snnNmJEL0E3KQTjunRnLZXdeZq9Nb+44Kns7E7jmHXWodzx/5mFETVUwJhVSYh
	JjJVqCy3Vf20OJuwLXCvys4K7zGNkQCP9sSkCZZnG6HGTs9KRK/nut5EdLG7hXVrGQU4JbNQqxTsI
	X75HQhgg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdbCa-0000000BjUy-2QqA;
	Tue, 15 Dec 2026 22:40:56 +0000
Received: from mail-wr1-f52.google.com ([209.85.221.52])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdbCO-0000000BjKU-0KuM
	for linux-amlogic@lists.infradead.org;
	Tue, 15 Dec 2026 22:40:45 +0000
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4a5024b3c28so1168344f8f.0
        for <linux-amlogic@lists.infradead.org>; Tue, 15 Dec 2026 14:40:43 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797374442; x=1797979242;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=pEHtIfeDO94++EgIxejcIjvagV3ZgSErriaPZGzPtHo=;
        b=NLo7jUH1DcLYnaRliPdpReaBvd6p4cObMbNFyX1npIqgCB30HGT+3tu2dsqsoI80Y6
         UL+4uOAN7JrMA8549l2Qz7D+7Dog7mMELuaSQKZz9a80sc+nDp3t6B43F2YwEdQkgV9h
         7VskHVKfmtxMqewhYJV0gN9Xa0TqBzNZIYIW7lmDnlmTzfHu2SZL5bOC4BqyG6IcBPqb
         5keZpFoSfeKAdcHmj9x8znKdrpDmEbr1Hy+gyWRQCBm4YqirdyyVTCYSbdxuHvqPi4ey
         l3Qn3Sz81yctS7i4tieYbcmQBZNsnRYVjcJZCAd2warWzRN1nQ0LUd58I71saD3kLqiF
         G60w==
X-Forwarded-Encrypted: i=1; AL+hErFec2VwwzdR2FCM6+vsjj2YJxrZ92Jg1TxgrOkW3K0vOWpqP8etEU47c4GVdsZjXIr+/lFinF7kyDeeLvt4@lists.infradead.org
X-Gm-Message-State: AB4q+uH3x/KSgRsi3tTblwVd1NLuZJY1YldBkzOrOHq+rRTy59jz9o58
	kUHYmqO28OU/FpZzW0+A4jRaRXXSkZxE5qRswaPrkZNtne8DrUI0Wb8M
X-Gm-Gg: AZFdTZdfn2k+q+2y6U28PgjEL9aIezjcbcskRmJkJkWJbxOfuPCxLjoYCBN6CTp1P5F
	M3WU4BY04UPYauGbicIcAocSYYesK/BRg/ogSM3RjlQqdi9n5Hu9CrYIz+OG2+PeRGKxH0rv98n
	yAqwzh5uUlEao6hERxa2qfn2vZFBOy3u1xteJGzW3Ms2dCuiux5JvdD/5gX+DnfzaCeV+JlY8Ih
	qA0kZhkWzhFW4VqpFP8c42c1rI08SyOrTaDRP/XbcyjlQekiHMAOV3IpoFa33GKyTTXfyBkxk4S
	MGXiXsDMdKvOinoCMekueVFgzNGpvCDZg0hGRz02ZBKEITmXg5/BFdowaXqSkLTnNoLXp2RAdOw
	SaJ51sjcnW7jbzMthG4NLTP2NLMD8g65B7o6MXbsgZQycbthkXgIkBn0AfVnQyy45jg5jk5xkhz
	XUbA5w3gX6szrtbHTSAds/y+v5BTBuCvBM3nmcpXjTdxWJorlhsQnfwp+ii5COcNMWImPCz3RfP
	KeUpIZKapyM62hf7SmDAU/zsR3OF49c23mU1r6N+THaQgk7PoThzsCBZZGgYBheUpgbKmyvi+I5
	KkRondPLo9GUw8W3sEi6DAZLJFL5giuYRiQiNbp6o8xRHPuq6Ydj4NofbyZLrFgyzQtmd6ugpTJ
	p0rQ3vEcMbDsLjanbAYeK/0Kg1w==
X-Received: by 2002:a05:6000:2310:b0:4e1:419c:c1c0 with SMTP id ffacd0b85a97d-4ea83b8465dmr470053f8f.22.1797374442208;
        Tue, 15 Dec 2026 14:40:42 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5848aaf3sm1397219f8f.2.2026.12.15.14.40.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 14:40:41 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Ulf Hansson <ulfh@kernel.org>
Cc: Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-mmc@vger.kernel.org
Subject: [PATCH 4/5] mmc: meson-gx: run HS400 at 200 MHz on the T7
Date: Tue, 15 Dec 2026 22:40:30 +0000
Message-ID: <20261215224031.292008-5-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215224031.292008-1-tanure@linux.com>
References: <20261215224031.292008-1-tanure@linux.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_144044_143518_FD3913E1 
X-CRM114-Status: GOOD (  11.63  )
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

HS400 needs a controller clock of twice the bus clock. From the
1000 MHz input the integer divider gives 166 MHz, not 200 MHz. In
HS400 only, run the first input at 800 MHz. Other modes keep the
crystal, as their tuning needs a divider above one.

On the Khadas VIM4 reads go from 172 MB/s to 184 MB/s.

Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 drivers/mmc/host/meson-gx-mmc.c | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/drivers/mmc/host/meson-gx-mmc.c b/drivers/mmc/host/meson-gx-mmc.c
index a0655e04e028..bccc84fbdef7 100644
--- a/drivers/mmc/host/meson-gx-mmc.c
+++ b/drivers/mmc/host/meson-gx-mmc.c
@@ -147,6 +147,7 @@ struct meson_mmc_data {
 	unsigned int always_on;
 	unsigned int adjust;
 	unsigned int irq_sdio_sleep;
+	unsigned long hs400_clkin0_rate;
 	bool has_pipeline_clk;
 	bool has_hs400;
 };
@@ -167,6 +168,8 @@ struct meson_host {
 	void __iomem *regs;
 	struct clk *mux_clk;
 	struct clk *mmc_clk;
+	struct clk *clkin0;
+	unsigned long clkin0_rate;
 	unsigned long req_rate;
 	bool ddr;
 	bool hs400;
@@ -410,6 +413,14 @@ static int meson_mmc_clk_set(struct meson_host *host, unsigned long rate,
 	writel(cfg, host->regs + SD_EMMC_CFG);
 	host->ddr = ddr;
 
+	if (host->data->hs400_clkin0_rate) {
+		ret = clk_set_rate(host->clkin0, host->hs400 ?
+				   host->data->hs400_clkin0_rate :
+				   host->clkin0_rate);
+		if (ret)
+			return ret;
+	}
+
 	ret = clk_set_rate(host->mmc_clk, rate);
 	if (ret) {
 		dev_err(host->dev, "Unable to set cfg_div_clk to %lu. ret=%d\n",
@@ -474,6 +485,10 @@ static int meson_mmc_clk_init(struct meson_host *host)
 					     "Missing clock %s\n", name);
 
 		mux_parent_names[i] = __clk_get_name(clk);
+		if (!i) {
+			host->clkin0 = clk;
+			host->clkin0_rate = clk_get_rate(clk);
+		}
 	}
 
 	/* create the mux */
@@ -1505,6 +1520,7 @@ static const struct meson_mmc_data meson_t7_data = {
 	.always_on	= CLK_V3_ALWAYS_ON,
 	.adjust		= SD_EMMC_V3_ADJUST,
 	.irq_sdio_sleep	= CLK_V3_IRQ_SDIO_SLEEP,
+	.hs400_clkin0_rate = 800000000,
 	.has_pipeline_clk = true,
 	.has_hs400	= true,
 };
-- 
2.56.1


_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic
