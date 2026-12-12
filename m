Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19D17606A31D
	for <linux-amlogic@archiver.kernel.org>; Sat, 12 Dec 2026 05:57:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=L373XwOo;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ii/d3qOp
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=CueaOCktngPeKOY5kdNlGHOYt6ZMuNrkuAc+OQTRvms=; b=L373XwOo3aoBHGtbUgKUNAyHOp
	nzo6God38+jEeN7PYg9wNx/8s1Lh4lHtZNXgVCJS7iwoix40UKBs/oPKghEMN128mG4E3s8F6JvcZ
	Y6yuC5VQSOeLr2tvlkq5rSGCAy/N/FhXNzCdv/4+iJX1lwmuT25oO8Gn+Sj0lGmf11TI04IHbl9pv
	4epe6V/rH9VcsSlTE0FkA3yHz4I/0ZqLW86uEVCgjiGEbqu4RW0YyoTlr7707aY4XOmphbSmcibLF
	9hFOOqNXbXTgyIDH3/prgT+YMSqYntq24lvqwIXYQ5z4mAOyWfkSzXQLFi02pkJMipOIDw4m2zbEs
	RqXjb6wg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcG6p-00000002ZRB-0gyj;
	Sat, 12 Dec 2026 05:57:27 +0000
Received: from mail-pg1-x530.google.com ([2607:f8b0:4864:20::530])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcG6l-00000002ZQV-36hL
	for linux-amlogic@lists.infradead.org;
	Sat, 12 Dec 2026 05:57:25 +0000
Received: by mail-pg1-x530.google.com with SMTP id 41be03b00d2f7-ce1897021easo1408358a12.1
        for <linux-amlogic@lists.infradead.org>; Fri, 11 Dec 2026 21:57:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797055043; x=1797659843; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=PbgQONY0VvcIDe7QsRku7gvtCj3NAHaNTOPiZRzUbqc=;
        b=Ii/d3qOpBtoppIaVqDYnT6Q3uXLFdiTf3N+44xLxNI+ixaLzKQNeyJTptTz0pXQ2jq
         Sxe8vS0emPN5Xz4rOZ3PpjoitwrRPt5hiPLJwgibpnX/Kw21Bonjo9ZLqcvW3brBZ55X
         mb/x3tW40Q2FM5di0J2x5TPOm9DD2TVgZaYyJlJESirPliZ1ux0feUE0ObbijjhIT7ce
         NcFp8XZ7JeYpY5nHqdJUoudKs6zHd3W2UFxcSA/EWb3Z5TfSSgDuX38dmK7ytpR//+Jy
         GqwbQdqN2z1oGxWCwFqtuNGM1uRsdqNNHQgaxyAfmO3QK1s1cIlRUxtXrbuVKa62aowO
         vOdQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797055043; x=1797659843;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PbgQONY0VvcIDe7QsRku7gvtCj3NAHaNTOPiZRzUbqc=;
        b=DjffbYfUKCn3UKUGupj747vS7ALuEVg+h2vgMVHifwpifeP6FqBPpBry9pnDq3XIuk
         2r86g+H/dkcOOnT0xdU+rMB4daNjgfP9JFtEr7xgLbh7ez7trcRKz+/Rw3gcZ+7EwY8L
         3Vl41yQLG22p29YL14HkUbzttsLVNZGqDuKxwiwU8NG8zbnRc629Dw52opJt8q1815Iu
         4qICofplDnCbmM4FG8gEODWx/rbrJ55BBN25ZB3IHkDEB/XW5ieJSaG3IbMp3NftZ0y2
         STRdEupemyh8DcUD9MYL/rLqjejWf/sfgSJh6Bamh1fZVm9APW8+Pky87yXhCVd3ZrWv
         CxGA==
X-Forwarded-Encrypted: i=1; AL+hErGjTxccfC/M2qNk0PoUGCfT71yeBiXBbywg+oINulzKdOMA87Bq87DT827gu5hsAaAsa9MYV5Psku9JOvH7@lists.infradead.org
X-Gm-Message-State: APuU4Z8sgpDGqwdBk7SFpXlpxvMAjQwMWDMzD+m5F3lrtSA07FXV+xeK
	ZTxSTFlPwebkNn/RzALK/W2JmmcjV6uAGkOf00dFDxizvQ6kLyqbQZTr
X-Gm-Gg: AZFdTZftDIPOh0zJWYCjthi/cZ/9B8m2E0pPledIOwiKalbt5ln2TTm0TPAqBin3GdE
	gpHSiMQZ3m7m8GOFKyt6VXOOEyj0yrdSXIhkHH4p1wOOvSRWu8zXNv2T9xvCkpiJuWxM6aNiRe5
	iNt6pnm38XeCW0McbZhhmewLVTAgCIE+CeRx6lsV1xQ3zz0A5tA6PvZz8KQeFQQe4a+/Op0FjxJ
	tLJWyFQ5TgFNhd/LozBf8EtXvvFCaONCEuxOaVRmVhIhQOtZzXB1LBwsjwKICO6vkoIJJQMBfSK
	DOkaU+28obTDeBx9vEBXyg3BVrjrP6ipgbt9LGnstXixUcyBqlWWYRRQkyz5qocInbwqkKTdF14
	XN12bTAZO00qKb0Nc7IJXyGDXH3mr9lQChZ4rVH07syxUp4p7qDUy+icAceVjQcwQiV6BnEkPFd
	EY+w6BUIh/1mEOfWP8l2JZhnXptKujH/7xUjxPx3/LDJlT0izgbWUkzbFhb/o8aMca2I+p8O6mI
	lguduFtPSnR3+aQIx1ds+wZD+NPZbLC2lH4nQzDyEzpnZWCkOKqVIQxfuWL0n6lY/OZUb9zJm5s
	Lig4PLlRTe3m7DJ8KMgXSkW2lal6vpkez04KagnFYMOZGsRnM7FeK3tEFkKvPM3GrxJD68XiuPq
	cLC8KmbO5046w3mcnDWQHxg==
X-Received: by 2002:a05:6a20:c885:b0:41b:6817:2878 with SMTP id adf61e73a8af0-42340b23a57mr43558637.12.1797055042573;
        Fri, 11 Dec 2026 21:57:22 -0800 (PST)
Received: from shan-YTG-XXX.. (ec2-16-163-163-222.ap-east-1.compute.amazonaws.com. [16.163.163.222])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce195c871d3sm2858598a12.19.2026.12.11.21.57.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 21:57:22 -0800 (PST)
From: ShanShanZhang <shanshanzhang711@gmail.com>
To: Ulf Hansson <ulfh@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	linux-mmc@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org
Cc: Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Clark Williams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	linux-rt-devel@lists.linux.dev,
	baijiaju1990@gmail.com
Subject: [PATCH] mmc: meson-mx-sdio: Use raw locking for IRQ context
Date: Sat, 12 Dec 2026 13:57:06 +0800
Message-ID: <20261212055706.33695-1-shanshanzhang711@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_215723_847570_B1B460E3 
X-CRM114-Status: GOOD (  13.61  )
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

meson_mx_mmc_irq() is the primary handler of a threaded IRQ, so it runs
in hardirq context.  It reads the IRQ status and command state, reads
the command response if a command has completed, and acks the pending
interrupts through the MMIO regmap.

On PREEMPT_RT the default regmap spinlock_t is sleeping, so those
register accesses can sleep in hardirq context.  Set .use_raw_spinlock
in the regmap config; the MMIO bus uses fast I/O, which makes regmap
select the raw_spinlock implementation.  The critical sections only
perform short register accesses.

host->irq_lock serializes the command register sequences between
meson_mx_mmc_start_cmd(), meson_mx_mmc_irq() and the timeout callback.
Since the hardirq path also takes it, convert the lock to a
raw_spinlock_t and use the raw lock variants.  Behavior on non-RT
builds is unchanged.

Fixes: 59472e8c2943 ("mmc: meson-mx-sdio: Switch to regmap for register access")
Signed-off-by: ShanShanZhang <shanshanzhang711@gmail.com>
---
 drivers/mmc/host/meson-mx-sdio.c | 17 +++++++++--------
 1 file changed, 9 insertions(+), 8 deletions(-)

diff --git a/drivers/mmc/host/meson-mx-sdio.c b/drivers/mmc/host/meson-mx-sdio.c
index 5d48c8e7fbf9..b3eafed1826f 100644
--- a/drivers/mmc/host/meson-mx-sdio.c
+++ b/drivers/mmc/host/meson-mx-sdio.c
@@ -110,7 +110,7 @@ struct meson_mx_mmc_host {
 	struct clk			*cfg_div_clk;
 	struct regmap			*regmap;
 	int				irq;
-	spinlock_t			irq_lock;
+	raw_spinlock_t			irq_lock;
 
 	struct timer_list		cmd_timeout;
 
@@ -201,7 +201,7 @@ static void meson_mx_mmc_start_cmd(struct mmc_host *mmc,
 	send |= FIELD_PREP(MESON_MX_SDIO_SEND_COMMAND_INDEX_MASK,
 			   (0x40 | cmd->opcode));
 
-	spin_lock_irqsave(&host->irq_lock, irqflags);
+	raw_spin_lock_irqsave(&host->irq_lock, irqflags);
 
 	regmap_update_bits(host->regmap, MESON_MX_SDIO_MULT,
 			   MESON_MX_SDIO_MULT_PORT_SEL_MASK | BIT(31),
@@ -220,7 +220,7 @@ static void meson_mx_mmc_start_cmd(struct mmc_host *mmc,
 	regmap_write(host->regmap, MESON_MX_SDIO_EXT, ext);
 	regmap_write(host->regmap, MESON_MX_SDIO_SEND, send);
 
-	spin_unlock_irqrestore(&host->irq_lock, irqflags);
+	raw_spin_unlock_irqrestore(&host->irq_lock, irqflags);
 
 	mod_timer(&host->cmd_timeout, jiffies + timeout);
 }
@@ -406,7 +406,7 @@ static irqreturn_t meson_mx_mmc_irq(int irq, void *data)
 	u32 irqs, send;
 	irqreturn_t ret;
 
-	spin_lock(&host->irq_lock);
+	raw_spin_lock(&host->irq_lock);
 
 	regmap_read(host->regmap, MESON_MX_SDIO_IRQS, &irqs);
 	regmap_read(host->regmap, MESON_MX_SDIO_SEND, &send);
@@ -419,7 +419,7 @@ static irqreturn_t meson_mx_mmc_irq(int irq, void *data)
 	/* finally ACK all pending interrupts */
 	regmap_write(host->regmap, MESON_MX_SDIO_IRQS, irqs);
 
-	spin_unlock(&host->irq_lock);
+	raw_spin_unlock(&host->irq_lock);
 
 	return ret;
 }
@@ -457,13 +457,13 @@ static void meson_mx_mmc_timeout(struct timer_list *t)
 	unsigned long irqflags;
 	u32 irqs, argu;
 
-	spin_lock_irqsave(&host->irq_lock, irqflags);
+	raw_spin_lock_irqsave(&host->irq_lock, irqflags);
 
 	/* disable the CMD interrupt */
 	regmap_clear_bits(host->regmap, MESON_MX_SDIO_IRQC,
 			  MESON_MX_SDIO_IRQC_ARC_CMD_INT_EN);
 
-	spin_unlock_irqrestore(&host->irq_lock, irqflags);
+	raw_spin_unlock_irqrestore(&host->irq_lock, irqflags);
 
 	/*
 	 * skip the timeout handling if the interrupt handler already processed
@@ -633,6 +633,7 @@ static int meson_mx_mmc_probe(struct platform_device *pdev)
 		.val_bits = 32,
 		.reg_stride = 4,
 		.max_register = MESON_MX_SDIO_EXT,
+		.use_raw_spinlock = true,
 	};
 	struct platform_device *slot_pdev;
 	struct mmc_host *mmc;
@@ -660,7 +661,7 @@ static int meson_mx_mmc_probe(struct platform_device *pdev)
 	host->mmc = mmc;
 	host->controller_dev = &pdev->dev;
 
-	spin_lock_init(&host->irq_lock);
+	raw_spin_lock_init(&host->irq_lock);
 	timer_setup(&host->cmd_timeout, meson_mx_mmc_timeout, 0);
 
 	platform_set_drvdata(pdev, host);
-- 
2.43.0


_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic
