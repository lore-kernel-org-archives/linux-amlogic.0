Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 499D3606A695
	for <linux-amlogic@archiver.kernel.org>; Mon, 21 Dec 2026 19:56:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Q6AzQs6d;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ITdocqCE
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	In-Reply-To:MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:
	Reply-To:Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date
	:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=LW4VbNSlcSR3rMsK1XdcTybg3j83NvYyIPUgisWs1m0=; b=Q6AzQs6dmPRtZvHl0Gn6Ba2xcq
	4wFgrSHAi3uq06MCYoTX03OspVTaajoSHnpBMYPAp8nzxlXkRaKCzKX6gi6PyPbTI+Lm5oCGy4ell
	zD0LWzvSsxxskZs/T7jCakcYu7LtJzR2S1zDIOtvortEuBKbARrJhzzWyLYGQYYPUMRMvLm+K0+yu
	5CXS0uUucZmiXkZtMo4GCC6yRKy5TmHyPTIHXJNJHUbppSSN+Et+crzsRcM1PVIqod3eKDF4lpRUW
	QlCP3FxC923eJ6G6cw5rHP1TQ/QYaGSaDkEAeCCmBO5pjZo5+n3H3cK0iT/gz7sJ/NhliIIGZYZjH
	vf190X4w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfjUy-0000000998h-4BME;
	Mon, 21 Dec 2026 19:56:45 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfjUw-0000000998b-3gJI
	for linux-amlogic@lists.infradead.org;
	Mon, 21 Dec 2026 19:56:42 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id A13A143D19;
	Mon, 21 Dec 2026 19:56:42 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 899401F000DB;
	Mon, 21 Dec 2026 19:56:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797883002;
	bh=1S6O8oJIauKa8Cd7VLJQl3UsRK3bzAw5L37AfMM+R6A=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ITdocqCER54xiU2gZwCYpSHeHXHRY+9dMueRvO5K475rzqN3C9Yl0NsBE1Ns+9c3D
	 XHVNLGiPr7f5mIQ/Zx08ubqOQZXrPNec9or8+CoPiM8VOlpd5VvFkKlLF7wrhYqF7A
	 YnXxc1CetpZDILEcwnX6cIzgKdJY4yQdKt6gJGUB6TEzX8LfD9kgx0Ioiw6dWTTixv
	 yoNUqq+HbE/Bek6ePouK1uA5WTpDHhh1+6IXlibj1hRkZE4sQqx0iNgsQpPIvIB03c
	 ToeL9z5ppIP8rPNDpURq9xgzYICB2El/bzsH35i/KUWdcBnRnAAImY++buAKa97SZN
	 fFpqb9Irm+f+w==
Date: Mon, 21 Dec 2026 19:56:38 +0000
From: Conor Dooley <conor@kernel.org>
To: msingh2127@gmail.com
Cc: Uwe =?iso-8859-1?Q?Kleine-K=F6nig?= <ukleinek@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Heiner Kallweit <hkallweit1@gmail.com>, linux-pwm@vger.kernel.org,
	devicetree@vger.kernel.org, linux-amlogic@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] dt-bindings: pwm: amlogic: Add Amlogic SC2
Message-ID: <20261221-rural-pliable-48920c7a1498@spud>
References: <20261221-sc2-pwm-v1-1-c99b6ad31f84@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
In-Reply-To: <20261221-sc2-pwm-v1-1-c99b6ad31f84@gmail.com>
X-BeenThere: linux-amlogic@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-amlogic.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-amlogic/>
List-Post: <mailto:linux-amlogic@lists.infradead.org>
List-Help: <mailto:linux-amlogic-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-amlogic>,
 <mailto:linux-amlogic-request@lists.infradead.org?subject=subscribe>
Content-Type: multipart/mixed; boundary="===============7190283498510914082=="
Sender: "linux-amlogic" <linux-amlogic-bounces@lists.infradead.org>
X-Spam-Status: No, score=-10.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============7190283498510914082==
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="8hDHJygnE3ctVYYC"
Content-Disposition: inline

--8hDHJygnE3ctVYYC
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Acked-by: Conor Dooley <conor.dooley@microchip.com>
pw-bot: not-applicable

--8hDHJygnE3ctVYYC
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCaymEdgAKCRB4tDGHoIJi
0sRIAP9XOASOimBsaRAzkiJIvmUue4snyFKB3dMeWzTR+dj8JgEAwRKCVKplwjKL
9tsZR26jkb3Wd97Sk+mror798qeHaAs=
=Jrsj
-----END PGP SIGNATURE-----

--8hDHJygnE3ctVYYC--


--===============7190283498510914082==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic

--===============7190283498510914082==--

