Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AB1E606A31F
	for <linux-amlogic@archiver.kernel.org>; Wed, 23 Dec 2026 23:09:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Zbk++JoH;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n0nyARWW
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	In-Reply-To:MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:
	Reply-To:Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date
	:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=8JsmFIctd5Je3oVN22THAZVB9rF+LdJht0vKSy9Gz4g=; b=Zbk++JoHU3it4WQ2PANKNbpIVK
	fKHzrgzEfrzQ9HsdjTj9LTlBPEop7noV0wK7OLr9CsRshtSDarL5cRkhMcWxEEGYfOHT/5A3VjtUT
	fzW8EMxbjPZFB0kLdrCtnlkH2FW/Mu7Q8hW53ekuANQXr7CHwJSSc3rHB3ycOC2eOaHllIgdUEuhW
	x6TOn52o9H+f4jFZOzyf/YvncV5Qv+VcRYMVHEcPg9eCBdlkE2zyKM8EL/UYbLqCZNrTlwnPAxTn3
	qvWA7/0PRtUk7/AsLX57yw6WX8ylJVxcfrZ60npsejuu6o7pOKRaYu4Kl3NpWhmY3uLvRVGiwjUFX
	0IJPa4Ew==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgVSL-0000000EBAw-0e1Y;
	Wed, 23 Dec 2026 23:09:13 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgVSJ-0000000EBAn-1dzl;
	Wed, 23 Dec 2026 23:09:11 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 7C793600F9;
	Wed, 23 Dec 2026 23:09:10 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6D0701F000D9;
	Wed, 23 Dec 2026 23:09:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798067350;
	bh=L0lQvLhbW1irxr4UhKGtwChiCqAHPsArxPALaj1+iYg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=n0nyARWWoxri4oJ/a+Lml00MbMSv39xUcCvsQWsb2j0O/y+Tleqf8NyKoKqpxGNCn
	 dSJicfG0RebaOwLgQwFX7ykoRo/B4d/AWQyxNlq6c6vuSZQhgqpeBN+zL/bzEr6zFq
	 DLNfyCpxnxEi3TVA6YmC2yNFl9bNSpQE8q1htKmPxTXYGBnwEcuTWTufvVjZCnAPro
	 bKKw0xKAJ20DhK51AOdt74P3bajBv3mfu8hGkYqZsbxI1RqljGkvjZ0h2gGAg1VILM
	 cgj+3Z1C9khfew/mVdj5u0byDuWE1r/zvxAHwwhlE4cTZEIMR6DLz4idjC4r9R/TxX
	 UPLZGP1Cb1tOQ==
Date: Wed, 23 Dec 2026 23:09:04 +0000
From: Conor Dooley <conor@kernel.org>
To: msingh2127@gmail.com
Cc: Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	Nuno =?iso-8859-1?Q?S=E1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	linux-iio@vger.kernel.org, devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org, linux-kernel@vger.kernel.org,
	Nick Xie <nick@khadas.com>,
	Christian Marangi <ansuelsmth@gmail.com>,
	Mauro Carvalho Chehab <mchehab+huawei@kernel.org>
Subject: Re: [PATCH v2] dt-bindings: iio: adc: amlogic,meson-saradc: Add
 Amlogic SC2
Message-ID: <20261223-magnetize-snack-2926ade141be@spud>
References: <20261221-sc2-saradc-v1-1-f442aebbc00a@gmail.com>
 <20261222-sc2-saradc-v2-1-4ed21f1f5039@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
In-Reply-To: <20261222-sc2-saradc-v2-1-4ed21f1f5039@gmail.com>
X-BeenThere: linux-amlogic@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-amlogic.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-amlogic/>
List-Post: <mailto:linux-amlogic@lists.infradead.org>
List-Help: <mailto:linux-amlogic-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-amlogic>,
 <mailto:linux-amlogic-request@lists.infradead.org?subject=subscribe>
Content-Type: multipart/mixed; boundary="===============5799933264821479967=="
Sender: "linux-amlogic" <linux-amlogic-bounces@lists.infradead.org>
X-Spam-Status: No, score=-10.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============5799933264821479967==
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="bnxcVptLYdcyVkFG"
Content-Disposition: inline

--bnxcVptLYdcyVkFG
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Acked-by: Conor Dooley <conor.dooley@microchip.com>
pw-bot: not-applicable

--bnxcVptLYdcyVkFG
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCayxUkAAKCRB4tDGHoIJi
0nL/APkBZhcDPM+NvUJYemp4kiHTXN4pr5ZEhEhFmwCyZ+v95AEAqNKsCY0kVZvW
2wAIGP2G/RVOxMgCcJXw/s7QL6cN3wQ=
=7ZiI
-----END PGP SIGNATURE-----

--bnxcVptLYdcyVkFG--


--===============5799933264821479967==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic

--===============5799933264821479967==--

