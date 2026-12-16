Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61B7D606A68E
	for <linux-amlogic@archiver.kernel.org>; Wed, 16 Dec 2026 19:10:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=XKGOpCWa;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gSwGoeAN
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Uk0EgB2MEgLX7ypeZSCmwEsEHoZZikznD73i/S4kchg=; b=XKGOpCWaL4psB6w10KPsugSZBB
	Ri+isTObXmiRTouDbRNQF4WgV/XQcIS2tHHNelpSCZNemnvscceEZJpUmZa7Fw6V5hpD7pJydMbB5
	7uYThs8YnY1COCRB0BbGKhmtfKUJ7aR8W8jmDDpQ6LQg8g7D5o4kP6xpHls0PpnVbYloPuHNGNDFp
	x0oTxwB0cJmouVjbSRrXekQG0jPuH0WykXRnpG7BkQk6j+BrMp7+q8Z5WyGNKtTAl/QPJpCDvoV14
	s0u2a2a++sz2nv6Bhd/ok4LpqAo0Ej0J1tAAmyQxTj1Hff/USuRtnbGwed2Z5Z9FkWnjgo+6E6Zms
	Hi5VmYfA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xduOo-0000000ErZj-0V5g;
	Wed, 16 Dec 2026 19:10:50 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xduOm-0000000ErZ7-2LON
	for linux-amlogic@lists.infradead.org;
	Wed, 16 Dec 2026 19:10:48 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 07A2A625A9;
	Wed, 16 Dec 2026 19:10:48 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 346011F00936;
	Wed, 16 Dec 2026 19:10:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797448247;
	bh=95hodPrHLOPeJkF6XUPWqeztrBBIYEGCjkTa+mkNRrI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=gSwGoeAN4eLPYf9OLrOTNKQouJ9dNwBdT4+8UilCWQ986L7ih6EenFxvcvSZBwwzd
	 CFbKw2bHdgzqfnQKGR8bumUGWHS0Yvgq2GiTnQ4ffBQeaWEtopfaA6kbEadS6pEA7l
	 jsaQ9Bm/vtJbUqq5dqa8932POBe9mb64jUqF8op2U6O+89+fcFlfnWh92WXGsXhEaS
	 zT0NIlioYa8fwXSWxEoA2/Hcg2nE0WfTdY4EhbkT0dXWo/Nvy4Kdzz9IMfpalHIwyg
	 YntudaDXT3VjEARQpQoSoiPZCRtvj2F20e5k//PGNRrciw0e+rBcwezFDfjbbLnPU6
	 HJqIE7C5a0vTg==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Xianwei Zhao <xianwei.zhao@amlogic.com>,
	Vinod Koul <vkoul@kernel.org>,
	Frank Li <Frank.Li@kernel.org>,
	linux-amlogic@lists.infradead.org,
	dmaengine@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Frank Li <Frank.Li@nxp.com>
Subject: [PATCH v4 4/8] dmaengine: amlogic: Allocate free_wq with devm to fix probe leak and remove order
Date: Wed, 16 Dec 2026 19:09:07 +0000
Message-ID: <20261216191002.2963792-5-lee@kernel.org>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
In-Reply-To: <20261216191002.2963792-1-lee@kernel.org>
References: <20261216191002.2963792-1-lee@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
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

aml_dma_probe() allocates aml_dma->free_wq with
alloc_ordered_workqueue() and frees it only in aml_dma_remove().  Every
error return in aml_dma_probe() after allocating free_wq therefore leaks
the workqueue, and on device removal aml_dma_remove() destroys free_wq
before devres frees the IRQ requested via devm_request_irq() and
unregisters the DMA device, allowing an in-flight IRQ or vchan tasklet
to queue aml_dma_free_desc() onto a destroyed workqueue.

Switch to devm_alloc_ordered_workqueue() and drop the explicit
destroy_workqueue() call from aml_dma_remove() so devres LIFO teardown
unregisters the DMA device and frees the IRQ before destroying free_wq,
and cleans up free_wq on probe errors.

Fixes: b84b5197e344 ("dmaengine: amlogic: Add general DMA driver for A9")
Closes: https://sashiko.dev/#/bug/linux-40905249-7176-4810-ad2a-09c510ff3201
Cc: stable@vger.kernel.org
Reviewed-by: Frank Li <Frank.Li@nxp.com>
Signed-off-by: Lee Jones <lee@kernel.org>
---

v3 => v4:
 - Correct commit message description of devres teardown order (no code change)
 - Fold Reviewed-by from Frank Li

v2 => v3:
 - Rebase onto latest linux-next (no functional change)

v1 => v2:
 - No changes

 drivers/dma/amlogic-dma.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/drivers/dma/amlogic-dma.c b/drivers/dma/amlogic-dma.c
index 684121d13fca..791bd82743d3 100644
--- a/drivers/dma/amlogic-dma.c
+++ b/drivers/dma/amlogic-dma.c
@@ -620,7 +620,7 @@ static int aml_dma_probe(struct platform_device *pdev)
 	if (!aml_dma)
 		return -ENOMEM;
 
-	aml_dma->free_wq = alloc_ordered_workqueue("aml_dma_free", 0);
+	aml_dma->free_wq = devm_alloc_ordered_workqueue(&pdev->dev, "aml_dma_free", 0);
 	if (!aml_dma->free_wq)
 		return -ENOMEM;
 
@@ -712,7 +712,6 @@ static void aml_dma_remove(struct platform_device *pdev)
 		if (aml_chan)
 			tasklet_kill(&aml_chan->vchan.task);
 	}
-	destroy_workqueue(aml_dma->free_wq);
 }
 
 static const struct of_device_id aml_dma_ids[] = {
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog


_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic
