Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70BF1606A331
	for <linux-amlogic@archiver.kernel.org>; Thu, 17 Dec 2026 09:03:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=khiH7HUQ;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RxxXc5g9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=Fhcna07JiMzYV0xcgLyIPjnwU12AW18ynBYGc7f29l4=; b=khiH7HUQxlw2Ta68xLIdyLWQZQ
	Imx2Y/ghQoHIY7yRQ1RBl5bd8zHZNnmwwTZu2J6nZdGiIT6CR9WQ2bd/CwhmYv8u7hhq6htWJEg5e
	hMXlASRKplg4b2Ija1S+T6czUXXjqL0Wc9iWrq9Hi0QSU7qFL+oM3qumNmmtfU1S6Ahz0r8O19Aw6
	g4xlAW8tsjMJMRmHqj6GLzTaTUUb91kmapEUcjPs5WolBjCgcKfyxWErh1n2UbD0dHLqh0hl2T1D8
	GODIigtEXbahxty8AX6hj8FHrJzrptnCmQF3wviyb1mL8H9IJzSdd2uSGYFfMGc7BOWxNT5UlG/AD
	CpKiPFcg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe7Oe-0000000G9kn-0lKo;
	Thu, 17 Dec 2026 09:03:32 +0000
Received: from mail-wr1-x433.google.com ([2a00:1450:4864:20::433])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe7Ob-0000000G9jW-2EBi
	for linux-amlogic@lists.infradead.org;
	Thu, 17 Dec 2026 09:03:30 +0000
Received: by mail-wr1-x433.google.com with SMTP id ffacd0b85a97d-4ebe34a780dso264303f8f.0
        for <linux-amlogic@lists.infradead.org>; Thu, 17 Dec 2026 01:03:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797498207; x=1798103007; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=SlBfk3Iq4AJaTHiC0DB0x2SagxcG13CtehE+yPPCKhU=;
        b=RxxXc5g9NECUvGnPYS0Aam6Ogj2XNK8lyFt4tHw5niF/g5briDqNG9/4uGiOkHQ8Is
         Jd+SZKqCJnG0hihoDwjyGgTF43mBUFed2d/dhpCG9i7ZFazl+qoW2qKH7G2RSnISDxvP
         hMyXCtva2R4rn8ttwlAdnOmmRR9bEx5TiK5+ueahXJt6BuL01K5KOG7YKfGaMPr/0Lse
         YiwKFgRIoY7PQlkhBBUVl+JO5Z/Kem7Ix0FBbTsz/Bok095hj9BQyE6X1uf+GLalXZNh
         TrK7SU0gjuIJV8CoOd9+QJojPD/a2zGBKZp3Y4oHQZge9Jrxs9KgETFRMTwMjTnkc+br
         GxZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797498208; x=1798103008;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SlBfk3Iq4AJaTHiC0DB0x2SagxcG13CtehE+yPPCKhU=;
        b=pLgrNKc+7jKXkyeFXAHQEg56QtHxfC9TJJwOHn7zjN2N9PxJ1e2bKUoPN9cGzxQVx8
         sDoDnakDNHdUYilSTjLj6+MgUfEs8AovGq2Ykdu3fH0hm4u8D7tQxMLE0nZIxmtY97Fr
         GB8/p2PjDDaj+OA2hOEMUX4vEdhmbDqBS8Pjjliq7BocxMw7VRaJFU1f73/okaEVnpBx
         lsvhdNBMV6kUrNZqn/MqavVvOjJJa1jeDoyMqH3/lFFXcNtkJEu+tF0s2HBaig4s9XcB
         7hOI0S6yC0GZPwR4QyPrkdVvM5b8/X7kKuVq5Ybq1TU2IlD6QP30NKRiwq9p2tB7kZuh
         lE5w==
X-Forwarded-Encrypted: i=1; AL+hErGTKT2UQe/i697w/RlxLBzXaGqpezwvZhJUw+Ia9ydYmetnUoGKL7oiwpKluFSzLMXJ36OERfBcUqe+9F2h@lists.infradead.org
X-Gm-Message-State: AB4q+uHWmuQOYMhOlyYP5yWZpCCSQSKRdJ3Jd1I3y2LNpJ+3689mgD0M
	ZsAyzOcFABVcdqU3j9N0iQMX179nNC3WQcbmM4poeJbCkhrgl0588g38
X-Gm-Gg: AZFdTZduy2WbweA2BV+7k1Yz7aTyIE6dgfVHkLx+FgDKC8NQ3h6+GJbhSQDU19lw9XM
	fOGl1jwWDGF8HOGEAfyaTsgRJHglYbc+dlfjePvUNV9bx71ihlxH+SN+RyOUFFtR2rn5dsMnhtn
	57dkITPd5082Z86u+zj4phSSWBowot1hC9CIBUV7af4jdAz2+dZmaxioepEF12t57KpzzwFbxTU
	U9s3cjVbXrWuSmBAsjBMQYXddHAfrOh4WMX+zeow2EQxvHSVbQtD5pP9JrKgJ7oW4/dUWOJQNL9
	lyASqj81lLv8FGJGH8fmOZYVMsqFibeXxY0a/WNcims4/wBTfHqaAzBihnjCFv0FpZrsfNUHDkT
	GmLJxSEZIBGVVrJ0Q3rnyi/n5eY2biqAA8U2hrIPf4MHJ2u7I7zop0Eotzks94jNbPeEspuXtSP
	f0cCQ1VEEHKKKSgCf5pS467epib+xSar2dea/jJflPJkrRDX+Hh9Qz39CxaSonRL0VQ4l9zG/rV
	3KSJxGVuXtJ09L4tZnZ9eVqMZfhdnLP4/ykj19RxtzCJCLWP6BDO1fiTnDo6LoYcrxmNiZRfnZh
	6XBPPD9XJEpCRhETAK9Xvy2D6UVBUlqyr/jdqOfZYTLI1B9wsoEfFwQhYuPWrf0=
X-Received: by 2002:a05:6000:430d:b0:492:b5e9:4916 with SMTP id ffacd0b85a97d-4ec1de58259mr2141705f8f.24.1797498207459;
        Thu, 17 Dec 2026 01:03:27 -0800 (PST)
Received: from shan-YTG-XXX.. ([64.118.158.203])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eb6d1e21fbsm6809304f8f.47.2026.12.17.01.03.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 01:03:27 -0800 (PST)
From: ShanShanZhang <shanshanzhang711@gmail.com>
To: ulfh@kernel.org
Cc: bigeasy@linutronix.de,
	martin.blumenstingl@googlemail.com,
	linux-mmc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	neil.armstrong@linaro.org,
	khilman@baylibre.com,
	jbrunet@baylibre.com,
	yinxin_1989@aliyun.com,
	clrkwllms@kernel.org,
	rostedt@goodmis.org,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org,
	linux-rt-devel@lists.linux.dev,
	baijiaju1990@gmail.com
Subject: [PATCH v4] mmc: meson-mx-sdhc: Move IRQ handling to threaded handler
Date: Thu, 17 Dec 2026 17:03:18 +0800
Message-ID: <20261217090319.409380-1-shanshanzhang711@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_010329_581897_3B151F63 
X-CRM114-Status: GOOD (  16.04  )
X-Spam-Score: 1.5 (+)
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
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The primary handler reads ICTL and ISTA through regmap. Since the
driver requests the IRQ with IRQF_ONESHOT, the primary handler still
runs in hard IRQ context on PREEMPT_RT. The MMIO regmap takes a
spinlock_t, which can sleep on PREEMPT_RT.

The IRQ is not shared and the primary handler does not need to mask
the interrupt source. Move the status check and error handling into
the IRQ thread and provide only a threaded handler. Keep IRQF_ONESHOT
so the interrupt line stays masked while the thread runs.

I found this by static analysis and have no runtime trace.

Fixes: e4bf1b0970ef ("mmc: host: meson-mx-sdhc: new driver for the Amlogic Meson SDHC host")
Signed-off-by: ShanShanZhang <shanshanzhang711@gmail.com>
---
Changes in v4:
- Keep the initialization of cmd at the declaration.
- Put the handler on the first line of devm_request_threaded_irq().
- Fix the IRQ context description and shorten the commit message.

Changes in v3:
- Drop the use_raw_spinlock change from v2.

Changes in v2:
- Merge the two handlers and provide only a threaded handler.

Previous version:
https://lore.kernel.org/all/20261216094840.149097-1-shanshanzhang711@gmail.com/

 drivers/mmc/host/meson-mx-sdhc-mmc.c | 23 ++++++-----------------
 1 file changed, 6 insertions(+), 17 deletions(-)

diff --git a/drivers/mmc/host/meson-mx-sdhc-mmc.c b/drivers/mmc/host/meson-mx-sdhc-mmc.c
index fb49ea71289e..424b8e51ca6c 100644
--- a/drivers/mmc/host/meson-mx-sdhc-mmc.c
+++ b/drivers/mmc/host/meson-mx-sdhc-mmc.c
@@ -538,7 +538,7 @@ static irqreturn_t meson_mx_sdhc_irq(int irq, void *data)
 {
 	struct meson_mx_sdhc_host *host = data;
 	struct mmc_command *cmd = host->cmd;
-	u32 ictl, ista;
+	u32 ictl, ista, val;
 
 	regmap_read(host->regmap, MESON_SDHC_ICTL, &ictl);
 	regmap_read(host->regmap, MESON_SDHC_ISTA, &ista);
@@ -546,6 +546,9 @@ static irqreturn_t meson_mx_sdhc_irq(int irq, void *data)
 	if (!(ictl & ista))
 		return IRQ_NONE;
 
+	if (WARN_ON(!cmd))
+		return IRQ_HANDLED;
+
 	if (ista & MESON_SDHC_ISTA_RXFIFO_FULL ||
 	    ista & MESON_SDHC_ISTA_TXFIFO_EMPTY)
 		cmd->error = -EIO;
@@ -565,19 +568,6 @@ static irqreturn_t meson_mx_sdhc_irq(int irq, void *data)
 		dev_dbg(mmc_dev(host->mmc), "CMD%d error, ISTA: 0x%08x\n",
 			cmd->opcode, ista);
 
-	return IRQ_WAKE_THREAD;
-}
-
-static irqreturn_t meson_mx_sdhc_irq_thread(int irq, void *irq_data)
-{
-	struct meson_mx_sdhc_host *host = irq_data;
-	struct mmc_command *cmd;
-	u32 val;
-
-	cmd = host->cmd;
-	if (WARN_ON(!cmd))
-		return IRQ_HANDLED;
-
 	if (cmd->data && !cmd->data->error) {
 		if (!host->platform->hardware_flush_all_cmds &&
 		    cmd->data->flags & MMC_DATA_READ) {
@@ -833,9 +823,8 @@ static int meson_mx_sdhc_probe(struct platform_device *pdev)
 		goto err_disable_pclk;
 	}
 
-	ret = devm_request_threaded_irq(dev, irq, meson_mx_sdhc_irq,
-					meson_mx_sdhc_irq_thread, IRQF_ONESHOT,
-					NULL, host);
+	ret = devm_request_threaded_irq(dev, irq, NULL, meson_mx_sdhc_irq,
+					IRQF_ONESHOT, NULL, host);
 	if (ret)
 		goto err_disable_pclk;
 

base-commit: 7cc687aec9c3ea7a341d9e3f691266c67ac5c2f3
-- 
2.43.0


_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic
