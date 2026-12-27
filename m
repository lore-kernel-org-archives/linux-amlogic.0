Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0487606A31F
	for <linux-amlogic@archiver.kernel.org>; Mon, 28 Dec 2026 17:18:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=WPrnFw63;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Mm0e9a+m
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Date:Message-Id:Subject:
	References:In-Reply-To:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=b5SEzFYHAuDkc1k40CISXAEve1qO2QZe0GDib2lbdws=; b=WPrnFw63saU/chOgZDv6UktYMa
	LBmU3JxzYomtfGBcgJJp8xWkyX1eNV9RHfWsewge+iEzFaOh0DkGkuuemMcJEc6qTYfONZP2PRBOM
	XHll8LyAMgsS7faLk6B7CDBJ0yCtDULcC69d1VaPtx9zvbNYDatSyqvNYMy7dC9duXph0b6Lbsdat
	miLa1ZTFE/FPja0+v5VxQv9h1shMudiwsRc7M3tjHn4X84/4VJ4nFyqCi9J4Geb3sW7RI2eQj3b93
	VYxQZGY/AljqrCMYvmdwDZ1ghgxNZzpa027adVsmOzY0Lu22CeYQV5k4Tv9ImyHa8ig1xXs2qx9jV
	pdzqrjSg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiEMr-00000002cZa-03Sl;
	Mon, 28 Dec 2026 17:18:41 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiEMp-00000002cZR-0Pte
	for linux-amlogic@lists.infradead.org;
	Mon, 28 Dec 2026 17:18:39 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 7338960EFD;
	Mon, 28 Dec 2026 17:18:37 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 101711F000D9;
	Mon, 28 Dec 2026 17:18:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798478317;
	bh=8/DcDBFH4pVy2K29dDW3QbGlgxqYtG2hUeMkv3lSUGY=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=Mm0e9a+mLEcIl3BDu6A5gFi6i4qBe9arVd5vJP44zxQ4YVSZmXsn/VI8rrm5yj+nG
	 3V8Vc6HO1BZcj2XjGSOqC1f5fQdRVCIOfLJkEVb+Eu6pJYFZbWwQezAjNb5vgd/zpK
	 VI2l4WKimVyggoQ+zNAhfmwguWtM65UYuTNl5J/1wZK2Sl9OmLuMsZ4kuCAHiPFjLt
	 KVTH/8aewpnHU6xo5mHg38Y2ofaMOvRo3pHMK8oTjDqK5kcKwyWxhUgt9vorXsHago
	 ADtaC62X5WiV4RJtu2hz9haMs5ydmUbary/GhXAsgFGdlkHtBJflTc5bTA60TOUiX9
	 7zvgLqFMm6Taw==
Received: from traversing.sirena.org.uk (localhost [IPv6:::1])
	by traversing.sirena.org.uk (Postfix) with ESMTP id 5C660432F193;
	Mon, 28 Dec 2026 17:18:35 +0000 (GMT)
From: Mark Brown <broonie@kernel.org>
To: Thomas Fourier <fourier.thomas@gmail.com>
Cc: Liang Yang <liang.yang@amlogic.com>, Feng Chen <feng.chen@amlogic.com>, 
 Xianwei Zhao <xianwei.zhao@amlogic.com>, linux-amlogic@lists.infradead.org, 
 linux-spi@vger.kernel.org
In-Reply-To: <20261218125040.102979-1-fourier.thomas@gmail.com>
References: <20261218125040.102979-1-fourier.thomas@gmail.com>
Subject: Re: [PATCH] spi: amlogic: spifc-a4: unmap the data buffer before
 freeing it
Message-Id: <179833402059.962067.11656203383202626547.b4-ty@b4>
Date: Sun, 27 Dec 2026 01:13:40 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1142; i=broonie@kernel.org;
 h=from:subject:message-id; bh=08BzrUw4vtbu9x1doMCRoBhhFuFSMPPnXsXYYqpemWg=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLKNZr5+khTw7HKffuV7SS+TPWtuZP1R/qtauC73hsfrn
 BTe27+8OkpZGMS4GGTFFFnisrhf1pe8XsN3cGEbzBxWJpAhDFycAjCR5nyGv3Jb112rnm17uydi
 TZBF0+E1197snD23x9/6X7IVd2Kexx1Ghklx7oxOiwqmbwu3kBTL0Q+Pqzosrlku1v32Q8a1ySd
 aOQE=
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB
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
X-Spam-Status: No, score=-11.5 required=3.0 tests=BAYES_00,DATE_IN_PAST_24_48,
	DKIMWL_WL_HIGH,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 18 Dec 2026 13:50:38 +0100, Thomas Fourier wrote:
> spi: amlogic: spifc-a4: unmap the data buffer before freeing it

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/spi.git for-7.5

Thanks!

[1/1] spi: amlogic: spifc-a4: unmap the data buffer before freeing it
      https://git.kernel.org/broonie/spi/c/e3c0d3dc8b1d

All being well this means that it will be integrated into the linux-next
tree (usually sometime in the next 24 hours) and sent to Linus during
the next merge window (or sooner if it is a bug fix), however if
problems are discovered then the patch may be dropped or reverted.

You may get further e-mails resulting from automated or manual testing
and review of the tree, please engage with people reporting problems and
send followup patches addressing any issues that are reported if needed.

If any updates are required or you are submitting further changes they
should be sent as incremental updates against current git, existing
patches will not be replaced.

Please add any relevant lists and maintainers to the CCs when replying
to this mail.

Thanks,
Mark


_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic
