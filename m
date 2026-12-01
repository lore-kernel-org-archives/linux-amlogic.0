Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D47CE606A320
	for <linux-amlogic@archiver.kernel.org>; Tue,  1 Dec 2026 12:31:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=yMAynQms;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xi1Ijo2T
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=RlxbiJyuw9k68sgDDAoBfZfKO+tX0Vt2gzE6rZl4jiY=; b=yMAynQmsVTRUJ7V0o/WnQbm59K
	aufUOjyGnCI0RcXj9LFXz+8N6wDxszz7XdgRiuw28pHIFoy9NdIAqnXAWIgiSAMJWbPY+Whhhzmge
	vozkO/pwk6IoW2WmeZlldBaRMhNtD2iZVPmU7H6PxfhvhpOoq7CkEEN2InFhwmom813NMO1qaggzc
	wmdiAvbfsPguktFTG7P7T/U7iXFjQ2cRRooYeSZhFx4uJwaQq586t1J1LwLeAmB89yGV9V8Amc9X0
	4Yj+qeseAGCG+H64IckWy8WNsbvc/XCUbL7GMh4ZNfEo72iZ2F29WgjmnxmsHHV42ecK1KMk8Z24o
	z6sIyYsA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYN1V-00000007mTC-0MSx;
	Tue, 01 Dec 2026 12:31:53 +0000
Received: from mail-pl1-x62e.google.com ([2607:f8b0:4864:20::62e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYN1P-00000007mNm-3Xsd
	for linux-amlogic@lists.infradead.org;
	Tue, 01 Dec 2026 12:31:51 +0000
Received: by mail-pl1-x62e.google.com with SMTP id d9443c01a7336-2f045b921caso66757835ad.3
        for <linux-amlogic@lists.infradead.org>; Tue, 01 Dec 2026 04:31:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796128307; x=1796733107; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gn0mOi1hJ2BBNyUhg6taxG60B0Csz6vzkqF3FGsVl5g=;
        b=xi1Ijo2TY1R/MpmyKzCuhXNehJfZGSEbWMWmG9nh1HouAgZeiQbvXs9oXSgt34azBF
         rLzP+0p2ZzMZeRC031slh+IUb+Tyg7GnMDaFUef2mpsc7NTFtcnGce3bN8nnVTGYSo36
         Ej90Bkl8DZoFzs8wWRGa50q80R3qtBzbFYkVvNnHv/zoMJMjeIe54qegE+9ejnpr+cSy
         r699fOexo7kU+pdLlr9KjdHcmDB6wxtvheb7NBMxgBnIAeUC+e0iPMG4wKhzWXCPsGSv
         VyR8t9tmsawFZ1fDuRj9bZYsRWutSDJj90tKuerYxnKpT1G9Ji4UTxa/vqnGUH4Pb+N0
         DL4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796128307; x=1796733107;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=gn0mOi1hJ2BBNyUhg6taxG60B0Csz6vzkqF3FGsVl5g=;
        b=ABrJKU2ysKGuafMNru1GRb8uRmfQC4yYaSmu9DHx12gVmDoMdv71vaRrzwPitzqk+2
         1gK62D/YUwLyB2Z3+gqZhXwhI3e4+16zigCcYnrrXZuOazMoElTxZWACwbhXHwpCFNGw
         Pk898LT+iTK7z9mym/95zkqMKcuxzoIF4IhXdDL7PcYzIA11E/LUE0tbBb1tGkih+bGc
         Fk2NaXx+LrnPZ94xvU6MEPVaAXqQ2i6W4f+fO93PQHzohWfu147H1iBmmGzhMWOoR9mQ
         s5z1TUOGGNxINM8hkePwAsLcI1MOS2litwEbWeVLq5zpmAMltcWmz7RpH6EoijEZJfCT
         dJOg==
X-Forwarded-Encrypted: i=1; AL+hErFhpyhR/NF/f0oSLKAYmyPAgWleZYKT6VL20638keYARdsXTJlpzUOmVPLFLZbPnFeic5F1Uft3wpu+t6rg@lists.infradead.org
X-Gm-Message-State: APuU4Z+7645fh4kq4pOOxB+Z0pTaoKm+cOE0S1qgPveQmD/v+gPbuACQ
	YGoeW+sL+bj9kHyEytMomcaKOoLM9lvRHkwTsYkrnKh2dIncychZA6mr
X-Gm-Gg: AZFdTZeTuIificY9FZLvcimOpbPrfdENSriG81ZT/7buhSnRAndVuIEy+NTMlC6Gk8r
	uP1mnio7muJ4P6WevRV1OZ+2RX28LvQBLeyHPWM9KUKf+sB0i7bXFECSGFW0X/TgUBr6C2N42Xf
	t9qAIEH22wqe3v3rKvS1a/fVFNzxAh6Zc30DjqczMtmk7lA1+JWp5mGGHZl77nIkZT69OZlL4CS
	OyGK48FFpBevPD1dGwAoATeqw+t5LNFKTDzx33ApawT0oWRTnU8n1cw9VlY6SkOLulKqlhYoiE+
	3QPrFKD3OIlm4PjhcNqmDdvvpVo71dl5bvRp2vhlD3eNsDgC7Xr/oOD65x6lHe6EyzBBLl4R/Vz
	KiFMeU1hDxHoDbsXZuk6ecX6nhWAu55RNq/euFyMWazwSkzQ0cQeIzSfMOUiAgrwl1jj39CHjwI
	zGnfhngxKyFVTnsClNsHhk2l6rFI494rXGa2S3HVr5WpYV1gssb52wvHdrEPj1/1yxxBNgTXcWj
	NzvNue4bcLnc3K0fdw4qcd0rmZmKYOFqLRVrs+G8v/jvzogXOo1FYBJlyq4elqagl+GdIMtqVDc
	uGnJLNTGRwY9QyQn7Fs3UIROh+S9Vtbd8fKAL6Htt1xISEYRc2I=
X-Received: by 2002:a17:902:e80b:b0:2eb:1dd7:3aa4 with SMTP id d9443c01a7336-2f03f181759mr406064065ad.34.1796128306828;
        Tue, 01 Dec 2026 04:31:46 -0800 (PST)
Received: from WIN-EMAETCAKUL0 ([101.94.236.74])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f099a4d875sm141489255ad.37.2026.12.01.04.31.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 04:31:46 -0800 (PST)
From: ZHENPENG YUAN <yuanzhenpeng210@gmail.com>
To: Ulf Hansson <ulfh@kernel.org>,
	linux-mmc@vger.kernel.org
Cc: Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Ulf Hansson <ulf.hansson@oss.qualcomm.com>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Jerome Brunet <jbrunet@baylibre.com>,
	linux-amlogic@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 2/2] mmc: meson-mx-sdhc: bounce multi-segment DMA requests
Date: Tue,  1 Dec 2026 20:31:30 +0800
Message-ID: <20261201123130.814-3-yuanzhenpeng210@gmail.com>
X-Mailer: git-send-email 2.54.0.windows.1
In-Reply-To: <20261201123130.814-1-yuanzhenpeng210@gmail.com>
References: <20261201123130.814-1-yuanzhenpeng210@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_043147_923176_E44FB843 
X-CRM114-Status: GOOD (  20.72  )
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
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The Meson MX SDHC controller takes one DMA address per transfer. With
the default single-segment limit, a sequential read on a Xunlei OneCloud
(Meson8b) typically reaches the device as a series of 4 KiB requests.

Allow up to 64 scatterlist entries when a contiguous 128 KiB buffer is
available. Copy fragmented writes into that buffer before DMA and copy
fragmented reads out after a successful transfer. Keep direct DMA for
single entries, including when the optional allocation fails. Bound the
block count so block-mode SDIO requests also fit the transfer limit.

In the previously reported OneCloud comparison, 1 MiB sequential reads
averaged 13.11 MiB/s with the original driver, 13.05 MiB/s with DMA
merging enabled and 69.43 MiB/s with the 128 KiB bounce buffer. The
platform reports a DMA merge boundary of zero, so MMC_CAP2_MERGE_CAPABLE
alone leaves the queue limited to a single segment.

Link: https://lore.kernel.org/r/CAEDN0nBEK5PvkV-eC11XHYG04Occgs6o9_9K67OZn+xtkh68yQ@mail.gmail.com
Signed-off-by: ZHENPENG YUAN <yuanzhenpeng210@gmail.com>
---

Notes (meson-v2):
    Changes since the RFC:
    - Use the scatterlist entry count to select the DMA path.
    - Use a managed page allocation for the buffer and keep the existing
      single-segment limit if allocation fails.
    - Keep the buffer at the tested 128 KiB request size. The merge-only
      comparison is linked above.
    
    RFC: https://lore.kernel.org/r/20261031200925.3364-1-yuanzhenpeng210@gmail.com
    Codex assisted with the implementation and changelog for this revision.

 drivers/mmc/host/meson-mx-sdhc-mmc.c | 86 +++++++++++++++++++++-------
 1 file changed, 65 insertions(+), 21 deletions(-)

diff --git a/drivers/mmc/host/meson-mx-sdhc-mmc.c b/drivers/mmc/host/meson-mx-sdhc-mmc.c
index 1f8f8f0fbdb6..c32564d20659 100644
--- a/drivers/mmc/host/meson-mx-sdhc-mmc.c
+++ b/drivers/mmc/host/meson-mx-sdhc-mmc.c
@@ -8,6 +8,7 @@
 #include <linux/clk.h>
 #include <linux/device.h>
 #include <linux/dma-mapping.h>
+#include <linux/gfp.h>
 #include <linux/interrupt.h>
 #include <linux/iopoll.h>
 #include <linux/module.h>
@@ -16,6 +17,7 @@
 #include <linux/property.h>
 #include <linux/regmap.h>
 #include <linux/regulator/consumer.h>
+#include <linux/scatterlist.h>
 #include <linux/types.h>
 
 #include <linux/mmc/host.h>
@@ -27,6 +29,7 @@
 
 #define MESON_SDHC_NUM_BULK_CLKS				4
 #define MESON_SDHC_MAX_BLK_SIZE					512
+#define MESON_SDHC_MAX_SEGS					64
 #define MESON_SDHC_NUM_TUNING_TRIES				10
 
 #define MESON_SDHC_WAIT_CMD_READY_SLEEP_US			1
@@ -48,6 +51,9 @@ struct meson_mx_sdhc_host {
 	struct mmc_command		*cmd;
 	int				error;
 
+	void				*bounce_buf;
+	dma_addr_t			dma_addr;
+
 	struct regmap			*regmap;
 
 	struct clk			*pclk;
@@ -223,8 +229,7 @@ static void meson_mx_sdhc_start_cmd(struct mmc_host *mmc,
 			   FIELD_PREP(MESON_SDHC_CTRL_PACK_LEN, pack_len));
 
 	if (cmd->data)
-		regmap_write(host->regmap, MESON_SDHC_ADDR,
-			     sg_dma_address(cmd->data->sg));
+		regmap_write(host->regmap, MESON_SDHC_ADDR, host->dma_addr);
 
 	if (cmd->data)
 		host->platform->set_pdma(mmc);
@@ -361,24 +366,59 @@ static void meson_mx_sdhc_set_ios(struct mmc_host *mmc, struct mmc_ios *ios)
 	}
 }
 
-static int meson_mx_sdhc_map_dma(struct mmc_host *mmc, struct mmc_request *mrq)
+static int meson_mx_sdhc_map_dma(struct meson_mx_sdhc_host *host,
+				 struct mmc_data *data)
 {
-	struct mmc_data *data = mrq->data;
-	unsigned int dma_len;
-
-	if (!data)
+	enum dma_data_direction dir = mmc_get_dma_dir(data);
+	size_t len = data->blksz * data->blocks;
+	struct device *dev = mmc_dev(host->mmc);
+
+	if (data->sg_len == 1) {
+		if (!dma_map_sg(dev, data->sg, 1, dir))
+			return -ENOMEM;
+		host->dma_addr = sg_dma_address(data->sg);
 		return 0;
+	}
+
+	if (!host->bounce_buf || len > host->mmc->max_req_size)
+		return -EINVAL;
+
+	if (dir == DMA_TO_DEVICE &&
+	    sg_copy_to_buffer(data->sg, data->sg_len, host->bounce_buf, len) != len)
+		return -EIO;
 
-	dma_len = dma_map_sg(mmc_dev(mmc), data->sg, data->sg_len,
-			     mmc_get_dma_dir(data));
-	if (!dma_len) {
-		dev_err(mmc_dev(mmc), "dma_map_sg failed\n");
+	host->dma_addr = dma_map_single(dev, host->bounce_buf, len, dir);
+	if (dma_mapping_error(dev, host->dma_addr))
 		return -ENOMEM;
-	}
 
 	return 0;
 }
 
+static void meson_mx_sdhc_finish_dma(struct meson_mx_sdhc_host *host,
+				     struct mmc_command *cmd)
+{
+	struct mmc_data *data = cmd->data;
+	enum dma_data_direction dir = mmc_get_dma_dir(data);
+	struct device *dev = mmc_dev(host->mmc);
+	size_t len = data->blksz * data->blocks;
+
+	if (data->sg_len == 1)
+		dma_unmap_sg(dev, data->sg, 1, dir);
+	else
+		dma_unmap_single(dev, host->dma_addr, len, dir);
+
+	if (cmd->error || data->error)
+		return;
+
+	if (data->sg_len > 1 && dir == DMA_FROM_DEVICE &&
+	    sg_copy_from_buffer(data->sg, data->sg_len, host->bounce_buf, len) != len) {
+		data->error = -EIO;
+		return;
+	}
+
+	data->bytes_xfered = len;
+}
+
 static void meson_mx_sdhc_request(struct mmc_host *mmc, struct mmc_request *mrq)
 {
 	struct meson_mx_sdhc_host *host = mmc_priv(mmc);
@@ -392,8 +432,8 @@ static void meson_mx_sdhc_request(struct mmc_host *mmc, struct mmc_request *mrq)
 
 	if (!ret)
 		ret = meson_mx_sdhc_wait_cmd_ready(host, cmd);
-	if (!ret)
-		ret = meson_mx_sdhc_map_dma(mmc, mrq);
+	if (!ret && mrq->data)
+		ret = meson_mx_sdhc_map_dma(host, mrq->data);
 	if (ret) {
 		cmd->error = ret;
 		mmc_request_done(mmc, mrq);
@@ -633,12 +673,8 @@ static irqreturn_t meson_mx_sdhc_irq_thread(int irq, void *irq_data)
 done:
 	if (ret && !cmd->error)
 		cmd->error = ret;
-	if (data) {
-		dma_unmap_sg(mmc_dev(host->mmc), data->sg, data->sg_len,
-			     mmc_get_dma_dir(data));
-		if (!cmd->error && !data->error)
-			data->bytes_xfered = data->blksz * data->blocks;
-	}
+	if (data)
+		meson_mx_sdhc_finish_dma(host, cmd);
 
 	meson_mx_sdhc_request_done(host);
 
@@ -828,8 +864,9 @@ static int meson_mx_sdhc_probe(struct platform_device *pdev)
 
 	mmc->max_req_size = SZ_128K;
 	mmc->max_seg_size = mmc->max_req_size;
-	mmc->max_blk_count = FIELD_GET(MESON_SDHC_SEND_TOTAL_PACK, ~0);
 	mmc->max_blk_size = MESON_SDHC_MAX_BLK_SIZE;
+	/* SDIO uses max_blk_count to split block-mode CMD53 transfers. */
+	mmc->max_blk_count = mmc->max_req_size / mmc->max_blk_size;
 	mmc->max_busy_timeout = 30 * MSEC_PER_SEC;
 	mmc->f_min = clk_round_rate(host->sd_clk, 1);
 	mmc->f_max = clk_round_rate(host->sd_clk, ULONG_MAX);
@@ -838,6 +875,13 @@ static int meson_mx_sdhc_probe(struct platform_device *pdev)
 	mmc->caps |= MMC_CAP_WAIT_WHILE_BUSY | MMC_CAP_HW_RESET;
 	mmc->ops = &meson_mx_sdhc_ops;
 
+	host->bounce_buf = (void *)devm_get_free_pages(dev, GFP_KERNEL | __GFP_NOWARN,
+						      get_order(mmc->max_req_size));
+	if (host->bounce_buf)
+		mmc->max_segs = MESON_SDHC_MAX_SEGS;
+	else
+		dev_warn(dev, "no DMA bounce buffer, using single-segment requests\n");
+
 	ret = mmc_of_parse(mmc);
 	if (ret)
 		goto err_disable_pclk;
-- 
2.54.0.windows.1


_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic
