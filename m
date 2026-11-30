Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49A53606A31A
	for <linux-amlogic@archiver.kernel.org>; Tue,  1 Dec 2026 12:10:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=nk20LknF;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FBLXE1ec
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Date:Message-Id:Subject:
	References:In-Reply-To:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=90RQGD4glrJUBl5bTNaDFRSlgdrTFcxCWmY72L20o34=; b=nk20LknFoBbcaOYGlqJPRWqWMS
	8dXEmh/lNR8AU7l0fVVEkQBH3qd2unppsrS5hNFcERcCU9Z2XpwAVnOkkhEp+yJ9BUFC48RnJOCEP
	HtZU32VCbnAiP4zVY0tdjLZdqTjQAlmr1sQTDfltB3NAEv3T3AB+ukH6diR9/gAfZbTPhc2q5NBNp
	/WEK94nP9LRi/777nHQZshBJ6sV5/jH0IlQCUKKinRczSkZe+dfJk3Gs8jGThPgsuDTV+dYdbfh88
	bK+83koZnCv9f6o7yGJk4sN0SqoBAaJZwwg+NM5ej/13uEY+4U/SHfY5a2fbVrs6lkmfYTRmfQn8I
	16z50cCQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYMge-00000007ib3-2DJA;
	Tue, 01 Dec 2026 12:10:20 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYMdJ-00000007iCA-0800
	for linux-amlogic@lists.infradead.org;
	Tue, 01 Dec 2026 12:06:54 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 55078624DC;
	Tue,  1 Dec 2026 12:06:52 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B2B411F00929;
	Tue,  1 Dec 2026 12:06:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796126811;
	bh=3D/VKUdkCoDm0Emg3ax4FoeeE6wRavmCMabkKR/guu0=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=FBLXE1ec7/cKzoa3xyO105GPRZzLTSU9nTq5i2EmsgRpwCbaenRSI3E1afeo68Du6
	 GC6ph7ufo0tWsZ8vBSqthPTe5GKr0munLnt5qOj8ujyvHLlcxaT0M7mPknMbDhqvVP
	 9y2OpUnVQ8KA3416W6rXxvNPdGYaZrkVpiRP7hvP6XhIWRBSWPTjVcncgX8sRPYf6w
	 JxzS3Ib+V4FpKoIoITnvb4jzX+aLSK40COPEgf4oZlwuLJF2D9p/FvnbUyZtQiNkq5
	 VCl+2Rtp2cq2YogfrfMMsYDD/C4sL4zO6A13/T4btRUcrsREU9jPhpnuQ4qyDrmQjM
	 4G7dQraDjaozw==
From: Mark Brown <broonie@kernel.org>
To: Liang Yang <liang.yang@amlogic.com>, Feng Chen <feng.chen@amlogic.com>, 
 Xianwei Zhao <xianwei.zhao@amlogic.com>, Gabor Juhos <j4g8y7@gmail.com>
Cc: linux-spi@vger.kernel.org, linux-amlogic@lists.infradead.org
In-Reply-To: <20261130-amlogic-spifc-a4-fix-typo-v1-1-4b869f6e68e0@gmail.com>
References: <20261130-amlogic-spifc-a4-fix-typo-v1-1-4b869f6e68e0@gmail.com>
Subject: Re: [PATCH] spi: amlogic: spifc-a4: fix typo in a constant name
Message-Id: <179606214582.253439.16406287816363617342.b4-ty@b4>
Date: Mon, 30 Nov 2026 18:09:05 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1115; i=broonie@kernel.org;
 h=from:subject:message-id; bh=xkFAK1MoftPmMr0JIRtFI+mvuKuPZ13XEMsGsyKwSRA=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLL5dkQ+SjedXVWyX1DAS8wge6mNrkncab7V8w5N2HMzN
 6XmEot+RykLgxgXg6yYIktcFvfL+pLXa/gOLmyDmcPKBDKEgYtTACaiz8HI8G/qjZNXRdVyA+4p
 Jgbvyb5fwLczoceJiS27R78r6hvnNYZ/2uf/B5wUuur4JnTS78QMlaNbJs39/TT3zH3Hwlvm1l1
 7uAE=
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

On Mon, 30 Nov 2026 18:58:36 +0100, Gabor Juhos wrote:
> spi: amlogic: spifc-a4: fix typo in a constant name

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/spi.git for-7.5

Thanks!

[1/1] spi: amlogic: spifc-a4: fix typo in a constant name
      https://git.kernel.org/broonie/spi/c/4409f6869f11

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
