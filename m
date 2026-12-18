Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45837606A6A5
	for <linux-amlogic@archiver.kernel.org>; Fri, 18 Dec 2026 12:51:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=IKmyUbNX;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cSsplpr9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=7NkDfJQ+El/+WWL27RBpfALgs9f+zFq0c9jZ63PkHVs=; b=IKmyUbNXBfvWztZoMD0HIWqJhD
	i2AWduh7C6Pbbw8PpCeO8j8XQABR8zi/rRer5TTP+t/pxNIfFOv+5q9Ga6jywtmd7+m3WQ4jbcBgR
	v4xIjPD+Hfieykk3yhbmisgLAyVsxy3MKNi7XbraRHvmvABhNUJFmE41sacStVnX6dnGnX2IJdRLk
	bQJXdn+i5G84qOY/juaV7wHwjBrT1X8vjP24+AAPYyNI66HB1xrKd07WG1VzupTXm0q2AOyWRCAoM
	d8HYvIEGeh7D0C78RbpJNj+ewqjsPCTTeMGgXZUZIrrBg966lOUEKsFYnmLI58+xU7KohvLeVSA9C
	7g9GX5vw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeXQQ-00000002SRo-2MZ8;
	Fri, 18 Dec 2026 12:51:06 +0000
Received: from mail-wr1-x431.google.com ([2a00:1450:4864:20::431])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeXQN-00000002SR6-3vhg
	for linux-amlogic@lists.infradead.org;
	Fri, 18 Dec 2026 12:51:05 +0000
Received: by mail-wr1-x431.google.com with SMTP id ffacd0b85a97d-4ebd4ef7f83so269225f8f.2
        for <linux-amlogic@lists.infradead.org>; Fri, 18 Dec 2026 04:51:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797598261; x=1798203061; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=lzOi9pkIcZ2B/ebC4YrZquDpVA7i0gwOzmJcInmpTKE=;
        b=cSsplpr9j1qLF7oPYaFBS533EJ5enbSlkmzOsZj1R7bEZBgzrpHp9wEIHsz+T4auhd
         inv0ITZSr5SMJ54RDzGc6bobBNyyyeeSOjF608xnpz8guY/7AlVHC+CQIwMU/g07Nf3T
         9lh9/7Wh4KLXpyHbWj66sRIpUTnu0Pmutcs1BxqjW3+5CbcvtjcK2lJQpYG4T+jgezdB
         Mwf1bTZ4e5OTp9rYy/fzj8AMRkqFE6mVeu8ZPaHTsb+2VpSMmwWjGetpFQ7xLqdG2PGk
         lkWhgpXu6pmeaoE/TJD/Et8abonRm1roxquTEVA/4Sn+DvugjyUarlzWsPIiUEE1GcrC
         L35g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797598261; x=1798203061;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lzOi9pkIcZ2B/ebC4YrZquDpVA7i0gwOzmJcInmpTKE=;
        b=2ZVka1J4nEUSO3G2hToAEn+VvyjPffyJ9qTugaHzVj3xEthCYfDrbuvh+IPa2ubF3h
         p9Ar/rbp9XZHwZyynbaUk+MAwGAldJvQSI7MdfVCef2hUvkbQBS+iUvb9ZzyUTVHmzUF
         DENP3uOoIAFn9k2mUcA76+GH0yzJXxvSZxDpbnGAtQVnIH+AyqxFm2Ej8HbXn7QZYFmA
         lt0KXHVclBotaE+MrUrVozdvixL91LkuelPfE0N+IGJak9ta5tZbRoKDexmu7exZPo41
         Dz7ZErODySY+1DBDLZmt15fEg0j2OEEHykAtJHb2hWn9kFVqWS1yF/tB4jlXJYCBqyC5
         jf/g==
X-Forwarded-Encrypted: i=1; AL+hErFx5AhgNFbfasBvGO1zU1vav3jbb2GRvcQMK1YGyo7rGg8YX6vbEqAHd6krWXoqw9WgAEQzXz3kOeAUbte3@lists.infradead.org
X-Gm-Message-State: AB4q+uEh6PgAqRyK3sHp5MdssPcUAadC8vxWD5MxxY+e7liPXqc1Vij4
	12yGPxGNGLTfY7oWcbil+OUH+Whqa6niJ4r+60SxRq3H2DMeoSkW8BdF
X-Gm-Gg: AZFdTZew0/w9jDFiBxNG2nMAafkY0kMk/IiNh/eOSkT/TkuKQ1ejxgLH9wtqRN9uuNd
	iPuEYTmmh1MTqg/X23DAjstJjDNDs4bF1LrLKOsKV4419CkswArBWMu9jjCHzA0tgB6yVDg0hut
	iphESPY0/79YwMFS/rQ2IwT6uFz+mJgqzVWAF+U9vuyHaFM82O7bcwmpA6M8L2c57q6x/Geh/ex
	XRPL3xyYgE7Py7SRM+t0g58t0Q/yKOFz/fWur7opPOTPtftxrosqv63RfWm5mQvml1knEE3CNms
	otpLjVPGdkmW1RX0n159p4c/yR4GgplJhDePqclnGMYBE/5q09fK/3MqWkgfOmMreK1o/KILK4y
	Zqp54hTEig3H3jeDo3OIsKECOFzb0VbkmrEJSIHa2BXbNolDmjpCOT2UminLol9/BgE3EX74/kt
	bMq2xuTpU2bs1GyWTIMR13zDXsdeNywDQhBm56ts+rwMVcmEhAbQHN+CDadjQkClB9eHb9RTCmA
	sZFTmrS41e/gNAx1XDEEfSKutO2UDmsvluNgtODi6BagPdXGYtP/aKCytvarO+zLbthrXmP+oat
	tPraVbILeTKWctycTzymXvFLu6jELew4ltVItDeIMPy7hjkHcTq9J4WUVc+YQaWlKCLAbUNHUVm
	7ubGxdJnCUp5bDFMT7xz1KiYzanJl4ncjXNQPvQae
X-Received: by 2002:a05:6000:184b:b0:4e0:37ef:334a with SMTP id ffacd0b85a97d-4ec1cfe60d6mr9837248f8f.3.1797598261089;
        Fri, 18 Dec 2026 04:51:01 -0800 (PST)
Received: from thomas-precision3591.paris.inria.fr (wifi-pro-83-006.paris.inria.fr. [128.93.83.6])
        by smtp.googlemail.com with ESMTPSA id ffacd0b85a97d-4ea5be5c6a1sm19664208f8f.23.2026.12.18.04.51.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 04:51:00 -0800 (PST)
From: Thomas Fourier <fourier.thomas@gmail.com>
To: 
Cc: Thomas Fourier <fourier.thomas@gmail.com>,
	Liang Yang <liang.yang@amlogic.com>,
	Feng Chen <feng.chen@amlogic.com>,
	Xianwei Zhao <xianwei.zhao@amlogic.com>,
	Mark Brown <broonie@kernel.org>,
	linux-amlogic@lists.infradead.org (open list:AMLOGIC SPIFC DRIVER),
	linux-spi@vger.kernel.org (open list:AMLOGIC SPIFC DRIVER)
Subject: [PATCH] spi: amlogic: spifc-a4: unmap the data buffer before freeing it
Date: Fri, 18 Dec 2026 13:50:38 +0100
Message-ID: <20261218125040.102979-1-fourier.thomas@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_045103_989375_26340F9A 
X-CRM114-Status: GOOD (  10.12  )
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
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

aml_sfc_raw_io_op() copies the bounce buffer of a read into
op->data.buf.in and frees it before calling aml_sfc_dma_buffer_release(),
which unmaps it. The CPU reads the buffer while it is still mapped for
DMA_FROM_DEVICE, so on non-coherent systems the data may be stale. When
the mapping goes through swiotlb, dma_unmap_single() also writes the
bounce data into the freed buffer.

Release the DMA mappings before copying and freeing the buffers.

Fixes: 4670db6f32e9 ("spi: amlogic: add driver for Amlogic SPI Flash Controller")
Signed-off-by: Thomas Fourier <fourier.thomas@gmail.com>
---
 drivers/spi/spi-amlogic-spifc-a4.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/spi/spi-amlogic-spifc-a4.c b/drivers/spi/spi-amlogic-spifc-a4.c
index 16346f50c7d9..4cbc8149d59e 100644
--- a/drivers/spi/spi-amlogic-spifc-a4.c
+++ b/drivers/spi/spi-amlogic-spifc-a4.c
@@ -613,15 +613,15 @@ static int aml_sfc_raw_io_op(struct aml_sfc *sfc, const struct spi_mem_op *op)
 	if (is_datain)
 		aml_sfc_check_ecc_pages_valid(sfc, 1);
 
+	aml_sfc_dma_buffer_release(sfc, op->data.nbytes,
+				   is_datain ? ECC_PER_INFO_BYTE : 0,
+				   is_datain ? DMA_FROM_DEVICE : DMA_TO_DEVICE);
+
 	if (op->data.dir == SPI_MEM_DATA_IN)
 		aml_sfc_put_dma_safe_input_buf(op, buf);
 	else if (op->data.dir == SPI_MEM_DATA_OUT)
 		aml_sfc_put_dma_safe_output_buf(op, buf);
 
-	aml_sfc_dma_buffer_release(sfc, op->data.nbytes,
-				   is_datain ? ECC_PER_INFO_BYTE : 0,
-				   is_datain ? DMA_FROM_DEVICE : DMA_TO_DEVICE);
-
 end_xfer:
 	return aml_sfc_end_transfer(sfc, CS_HOLD_CYCLE);
 
-- 
2.53.0


_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic
