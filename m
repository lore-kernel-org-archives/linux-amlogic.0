Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2611060A3816
	for <linux-amlogic@archiver.kernel.org>; Mon, 30 Nov 2026 18:30:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ZfVe0KzX;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=gcnQBsTK
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=nu3bDqE9soehLhf+iB9eAvfZ9U00Ur2zr1dyjCSoilc=; b=ZfVe0KzXlh2FXc5SEvr6ToCGVD
	/F4xhDLsGoJT4YzDlrfz2+OEbsjJK3wiJYUsABV1n5YFUit8cd5WUyWT9lPYeD1674hP7gQZ0aSfl
	oGiMTedVmBEHQY+n0/V4w21PjQRqkzUIfRZ0APJxCEkKqFq/dX/nFv334OFDAn7R3Hv+4d6PHw5sr
	Pus7N/dbTLnpqXgmBmcfZlrW5/1LP3mDSZfcAiZKIy4DUjDC1SXsvLlmP9H+nCKFrd7/5N3HPIx2P
	fI3rgZEwFLULad7/jrVisi1/N6noN9ITBU0WjIY1GtLoeIlw3OmRj8bmJrY3wsJtZfEU3vikKC5kp
	bpeQo1Yw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY69K-00000005cVj-3gcP;
	Mon, 30 Nov 2026 18:30:50 +0000
Received: from bali.collaboradmins.com ([148.251.105.195])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY68w-00000005cIp-0wMw
	for linux-amlogic@lists.infradead.org;
	Mon, 30 Nov 2026 18:30:33 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796063424;
	bh=2xxTJ/wrE4rJ/ie6dhh52t3XV3rE3NfQXWUiM97deNo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=gcnQBsTKL666eBQ9sl+euTNeAJBKsvteoQqi/aTesLdu57gj12/I3OS0tPj97S92e
	 H9MzRrBTj2bgVlgHBXouMxRAmaqxlC2/yzOKDewrPy9BiBhRvNRM78sPjVkFf4Dkpe
	 nR4OtrMb1XPCgQ27d7KMoI1OpNcglbwUsmPnrAVQTPz2l5vp+LdFx4vHuGxfVHGYTe
	 4CYSaVPbBKJy9Z3iWxihewmSSwbxH20q1ey3fG1ImCM+4oBwYfhZYb0ArArUeJEauV
	 ZOzfGRrDC2GwDM/A2ZJRTu4U8S4wMeKcNrTnwtCvtY6oL2xEvER/1FrmoGtzYPueSu
	 nlSApRsHbhVNQ==
Received: from nicolas-x1.lan (unknown [100.64.0.214])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: nicolas)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 107AA17E0A80;
	Mon, 30 Nov 2026 19:30:22 +0100 (CET)
From: Nicolas Dufresne <nicolas.dufresne@collabora.com>
To: neil.armstrong@linaro.org,
	Alfie Varghese <alfievarghese22@gmail.com>
Cc: Nicolas Dufresne <nicolas.dufresne@collabora.com>,
	gregkh@linuxfoundation.org,
	linux-media@vger.kernel.org,
	linux-staging@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	linux-amlogic@lists.infradead.org,
	error27@gmail.com
Subject: Re: [PATCH v3] staging: media: meson: vdec: propagate devm_clk_get() errors
Date: Mon, 30 Nov 2026 13:29:26 -0500
Message-ID: <179606297681.348956.8298737215020804453.b4-ty@collabora.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20260717030559.167-1-alfievarghese22@gmail.com>
References: <20260717030559.167-1-alfievarghese22@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_103029_301933_2630DFFB 
X-CRM114-Status: UNSURE (   6.82  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Fri, 17 Jul 2026 08:35:58 +0530, Alfie Varghese wrote:
> vdec_probe() hardcodes -EPROBE_DEFER for all devm_clk_get() failures.
> This masks the actual error code returned by the clock framework, such
> as -ENOENT when a clock is not registered or -ENOMEM on allocation
> failure.
> 
> Return PTR_ERR() instead to propagate the real error to the caller.
> 
> [...]

Applied, thanks!

[1/1] staging: media: meson: vdec: propagate devm_clk_get() errors
      commit: 0f812d946bd6a9a0f2a7912c566ba4b5c746f67f

Best regards,
-- 
Nicolas Dufresne <nicolas.dufresne@collabora.com>

_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic
