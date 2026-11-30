Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18396606A31A
	for <linux-amlogic@archiver.kernel.org>; Tue,  1 Dec 2026 12:27:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=NafLFld1;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IHwj8UDe
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Date:Message-Id:Subject:
	References:In-Reply-To:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=DIU91V4uBOhhWz7ZoezaLFVgu3r+kuGtP+swQ5V2mcI=; b=NafLFld1A0eMqia3e37ULrlVl8
	A+/Dy88x3Rgj72v2Ut8rSKEHuewTdm8YjnjjDWoyoQj1Eb7jyaLtsOOWEqOPOpdEfwhYKMDBeFqbO
	1LSu9r9WHlgga6h5skTufq8cVaFpVFsaj074VAJLcBjnVYnN0ML0vsgldmbUwKirnSB8DnuvNAlWy
	lHG01ODZsXky6x2eystDNVtD5xED0cauDc44VibQj0QChmFJVdXFa1oo7yb+Shm4NTm0aA21ZgMRU
	MHRZNcKqGMYlhFVT+ViKOa40fXGGJFmxaZZss6FGZMDMgji7+Yp/IoSdZv+F0tPJOWX7EZysDEBHf
	CFT8V3yw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYMwn-00000007leQ-2Hrh;
	Tue, 01 Dec 2026 12:27:06 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYMwl-00000007leA-2FBv
	for linux-amlogic@lists.infradead.org;
	Tue, 01 Dec 2026 12:27:00 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 33CD840760;
	Tue,  1 Dec 2026 12:26:59 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 825E51F00893;
	Tue,  1 Dec 2026 12:26:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796128018;
	bh=rjcui7JUX463YiwN5Cukdug6+XoRb/dgo4aFJGNvyZc=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=IHwj8UDeoC41br7Gvpehh7MnNuUGD/FCxBxk5HNk7xvrcq4tbHthCxcdTQqFaO/oX
	 r/vhkGOK0L4dluATcGH6zJkJWXTMXk+4GLPXm+DvoN2+dLg1kaJKTIByYSInxf3h2W
	 Hx5r+qL1GuSEPePS0YA6ifRIuHC84N0ty8qoRSfePyEjbZdiIxsQ233WCaaUptjezQ
	 Pvm2C8MAGa3w8eFMDK5+/gbmO/TKE1cjr58o8T7SLAwMr/ftO5chnakOGU7lR+2P30
	 /EZPVlCvh+2aUoaun3hWAtPQci+ybhRoriX3cN1K/H4egoJ46WSbxjW7NTTSbNZq8x
	 01KZGkOb2KBJg==
From: Mark Brown <broonie@kernel.org>
To: Pengpeng Hou <hppiscas@163.com>
Cc: sunny.luo@amlogic.com, xianwei.zhao@amlogic.com, 
 linux-spi@vger.kernel.org, linux-amlogic@lists.infradead.org, 
 linux-kernel@vger.kernel.org
In-Reply-To: <20261130132216.83127-1-hppiscas@163.com>
References: <20261130132216.83127-1-hppiscas@163.com>
Subject: Re: [PATCH] spi: amlogic-spisg: select REGMAP_MMIO
Message-Id: <179606479024.253439.17067810812973334932.b4-ty@b4>
Date: Mon, 30 Nov 2026 18:53:10 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1090; i=broonie@kernel.org;
 h=from:subject:message-id; bh=cRheAIMZRT+5fOlPK8/lhiC32pZ5Z3Nut4r6TZFC36M=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLL59vLPqXacZMIXruex0nvHPOWfP5gC9Yus7Zfrrjt1d
 drv7PilHaUsDGJcDLJiiixxWdwv60ter+E7uLANZg4rE8gQBi5OAZjIOh+G/6ETCxdfvL1UNblN
 4cjb68VLdBK/nmmeGfdds0ukwlbQ6hTDb7akhDPnRKfftWM52JujL7+17Wuv0woviQfxgbX2ofN
 W8QMA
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
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DATE_IN_PAST_12_24,
	DKIMWL_WL_HIGH,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 30 Nov 2026 21:22:16 +0800, Pengpeng Hou wrote:
> spi: amlogic-spisg: select REGMAP_MMIO

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/spi.git for-7.5

Thanks!

[1/1] spi: amlogic-spisg: select REGMAP_MMIO
      https://git.kernel.org/broonie/spi/c/af42f464b8b9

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
