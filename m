Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0691606A329
	for <linux-amlogic@archiver.kernel.org>; Mon, 30 Nov 2026 13:43:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=TXeboRrW;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mwwbmMxh
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	In-Reply-To:MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:
	Reply-To:Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date
	:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=0vWrIRCsDZ+8EYmQZUOJXmMehxZSOVFYTOJpJ6Nk8q0=; b=TXeboRrWLFbR67J2EBbB1UjA8l
	UB1RkdJwgDKj/fyqWxWeWK2VeTl6HimKSmTJzM7f/WQZbkb5rvBNoMvmfVYrkpTW1QBtkTwJB1sQh
	sElj7vh4CrVkrHyJqQ3w31Vwylos+KpXiAuhFxZzWS37TM8DpZcR4aLxIetY8U0dh/NlpbpMBqTWb
	XfZZ6JlPLZxSsAc4VUrU8Re8tCBYdFsA7EzCxy5TrN+OMWVvtQnxhcUWE1OTvqnhLnZh722gkdA6s
	J/6/9o+UZt/5XQR3dxbx4yyKL2knYOEdZ6cSF2qTUpz7mG843RFH4tDMauyxmjBDig0uoP6cF4Hw5
	IL+BbONw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY1fQ-00000004ktp-0SCc;
	Mon, 30 Nov 2026 13:43:40 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY1fO-00000004ktL-4C0v
	for linux-amlogic@lists.infradead.org;
	Mon, 30 Nov 2026 13:43:39 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 237F460A60;
	Mon, 30 Nov 2026 13:43:38 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8D7EE1F00923;
	Mon, 30 Nov 2026 13:43:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796046217;
	bh=svjKUwmdzhk7nl4MdpLIXU4PQS0oR6hZbMPU7C0PeQc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=mwwbmMxh493WbKXYd09XYJOamH5FnLWQSwc3b9jLTF9wpS5svLDKOHD6rKPAIA4AC
	 +DzsfYMLEB6ZSt/xcV7RS4edYGDbRxXxnKA8RJplLT9ON7ccROf/aRoa+gW6vijNAF
	 JB0Ol9jyqRu7Tf3m7cBb7/7vl2+UX4taDcu9HHSVtE1yYcm+/cS/+0BwmBu5zAfU8A
	 MD/p3XVW4wiPmLNlEaC21X4B6z4iMJ3BSC1yW3lboU+06Rc0md/PcleJ+6CN5BdFJX
	 Ns7O6LZJJbnwT1IUu86aLTqe2nEG03q9gHB9P8H2wzub1HXHNYFgYDxhf9wlZfGw4q
	 9NzCxcGF3M9AQ==
Date: Mon, 30 Nov 2026 13:43:32 +0000
From: Mark Brown <broonie@kernel.org>
To: Jiawen Liu <1298662399@qq.com>
Cc: Sunny Luo <sunny.luo@amlogic.com>,
	Xianwei Zhao <xianwei.zhao@amlogic.com>,
	linux-amlogic@lists.infradead.org, linux-spi@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] spi: amlogic-spisg: fix managed clock ownership
Message-ID: <a6c65871-bdda-4c4a-a11e-574143331483@sirena.org.uk>
References: <tencent_A1AF5465507D4851046481AE8A930A20EF06@qq.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
In-Reply-To: <tencent_A1AF5465507D4851046481AE8A930A20EF06@qq.com>
X-Cookie: One planet is all you get.
X-BeenThere: linux-amlogic@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-amlogic.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-amlogic/>
List-Post: <mailto:linux-amlogic@lists.infradead.org>
List-Help: <mailto:linux-amlogic-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-amlogic>,
 <mailto:linux-amlogic-request@lists.infradead.org?subject=subscribe>
Content-Type: multipart/mixed; boundary="===============2534822446113690262=="
Sender: "linux-amlogic" <linux-amlogic-bounces@lists.infradead.org>
X-Spam-Status: No, score=-3.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


--===============2534822446113690262==
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="K4AAq/jsfVnFrnQG"
Content-Disposition: inline


--K4AAq/jsfVnFrnQG
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Sun, Nov 29, 2026 at 04:40:13PM +0400, Jiawen Liu wrote:
> devm_clk_get_enabled() registers automatic cleanup for core and pclk,
> but the driver also disables both clocks manually during initialization,
> runtime PM, and removal. Devres later releases the original managed
> enable again.

This doesn't apply against current code, please check and resend.

--K4AAq/jsfVnFrnQG
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsNfYMACgkQJNaLcl1U
h9CWngf+MmCP4OqnHGgrUBdAblHCE2cOoWkqaWWs4CzQAcJxoyri2idPNy/HyL6o
eNi8Vb3p7nggSpFveSBuptmAjijCIP4OwxrB9gAMgGzwPce0FHcVMXty+YJjl17l
dSheEUlDgPPHgQTBnkQU71PgpYxarW6ZdTVvrROFFBMImJnuI3dl/eVUls6l1HA9
AXar3giJ7jazN8eKBk6fdKlXtzLz39AOc2gvUM046ISf9DJpgO+RHZTukhvA7qb0
kd5rPnfJ3nuJD3VJS+uEBy6ATP7RLhSRADlqWaJwbao5tSrRcMfg2MY181XrAYUz
Z0DG9Zyv33hkF2x1xO6pvBNpykWH1A==
=rysy
-----END PGP SIGNATURE-----

--K4AAq/jsfVnFrnQG--


--===============2534822446113690262==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic

--===============2534822446113690262==--

