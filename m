Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC752606A321
	for <linux-amlogic@archiver.kernel.org>; Sat, 26 Dec 2026 17:25:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=q61qlt4l;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xpg3v70w
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	In-Reply-To:MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:
	Reply-To:Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date
	:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=BBaCFPoC4xdegAQDijTz5/mqyNjJ4TJS08+QCnEwuIc=; b=q61qlt4lhDsatKX0xDGd0plSvu
	1RYe0njo7SFDG29e+5ZuYeIFvz/0RnpFZp47vS2DUpODhfHuTAZUi98IJXhiEpjIHPYcOX7/WJl3T
	Zpxb8n3lpoHQLdNmY5DHeZ4Lk1je2wSrLvTThPDk1LEPE1yAYG7WH9ueMfVsAoN/QfI+LpcY9rkx5
	lNnyhc5Zf0DU3wLzSlY0/XQIXqXSBEyZyzw9QLlgQtcFFO0Rf/DcWSdt+/QRY2J4ihJXAdW4iChjc
	JMWTadfweWXanlbyrlQww7WXeOOqMH8Q49x8oHZhRU8H2lAMGO+3gzDeM0ftH3Ghej7HFWtEk1h/r
	b16OUdyQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhVWK-0000000027y-3D9h;
	Sat, 26 Dec 2026 17:25:29 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhVWI-0000000027f-1sQ4;
	Sat, 26 Dec 2026 17:25:26 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 9E0224091A;
	Sat, 26 Dec 2026 17:25:25 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B5AD81F000DA;
	Sat, 26 Dec 2026 17:25:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798305925;
	bh=VqQlE8KOBAFP03LsuEzvtHMc9bWHezWWuUYKOdDA7zo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Xpg3v70waDjJ8yk6GHtikilftZbvK6jW/pRwtuBYfSNVa7XNlHbCRFJ3PxURTypLc
	 uN254NoXBSUsv5rCkTKy2rfNO8zByj0cL5tXaBULG8b+NZL+tk+NrBOQUJAcsNRGMy
	 Knwu1FSlrS994lyJ8g34JK66201OKKxjV4fzimF1/DBG7EzdUYRtuPB9P3M4S5PGrp
	 f60oygtyU9oMb0D1xZIQHfwgjKjbed+JSJ8bTBCshNMBm+0Hs+KtRc5ZcNyXamtO1M
	 MjddP7+LSF8aj7Bw0BKaKJe3woU+cteZATbqxSREFraV7wo4EwTwBusx7TT+phrjYr
	 L0+YosfMeO6mQ==
Date: Sat, 26 Dec 2026 17:25:20 +0000
From: Conor Dooley <conor@kernel.org>
To: Mayank Raut <msingh2127@gmail.com>
Cc: Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Bartosz Golaszewski <brgl@kernel.org>, linux-gpio@vger.kernel.org,
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 1/2] dt-bindings: pinctrl: amlogic: Add SC2
 peripherals pin controller
Message-ID: <20261226-override-humility-8d2b1778ee70@spud>
References: <20261222-sc2-pinctrl-v2-0-1c5966113162@gmail.com>
 <20261222-sc2-pinctrl-v2-1-1c5966113162@gmail.com>
 <20261223-bazooka-mantra-61d57d5ce88e@spud>
 <CAEsGsFnOomk53qAh4h+Y7oBvnjXay-5hBZt3mmcQbpV6t3uVLg@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
In-Reply-To: <CAEsGsFnOomk53qAh4h+Y7oBvnjXay-5hBZt3mmcQbpV6t3uVLg@mail.gmail.com>
X-BeenThere: linux-amlogic@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-amlogic.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-amlogic/>
List-Post: <mailto:linux-amlogic@lists.infradead.org>
List-Help: <mailto:linux-amlogic-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-amlogic>,
 <mailto:linux-amlogic-request@lists.infradead.org?subject=subscribe>
Content-Type: multipart/mixed; boundary="===============4783451701432559531=="
Sender: "linux-amlogic" <linux-amlogic-bounces@lists.infradead.org>
X-Spam-Status: No, score=-4.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============4783451701432559531==
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="vIhFARFF5h6vdhY+"
Content-Disposition: inline

--vIhFARFF5h6vdhY+
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 24, 2026 at 02:58:52PM +0530, Mayank Raut wrote:
> On Wed, Dec 23, 2026 at 11:10:07PM +0000, Conor Dooley wrote:
> > On Tue, Dec 22, 2026 at 09:08:20AM +0000, Mayank Raut via B4 Relay wrot=
e:
> > > +#define GPIO_TEST_N 86
> >
> > Is this an actual pin?
>=20
> Yes.

I would ack on that basis then, but for the request later in the thread
to reuse.

Cheers,
Conor.

--vIhFARFF5h6vdhY+
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCay/4gAAKCRB4tDGHoIJi
0h5PAQDpBWcRFVR1PNaY1zukGSJKvdV0WbYmYGUHigZz3RPjjQD/ROl3wbQtN97p
bqg7NgfoGlPyZsp3yIY4IIsgFfFNAgg=
=uSKI
-----END PGP SIGNATURE-----

--vIhFARFF5h6vdhY+--


--===============4783451701432559531==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic

--===============4783451701432559531==--

