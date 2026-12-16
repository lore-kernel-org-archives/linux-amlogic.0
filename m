Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1166606A324
	for <linux-amlogic@archiver.kernel.org>; Wed, 16 Dec 2026 12:03:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=w9pStyvg;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YBHc5ben
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	In-Reply-To:MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:
	Reply-To:Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date
	:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=HjikQ5ayplZMUpHmqUJz2p0vsHFP/YBwe1Wo96VbpDE=; b=w9pStyvghxSl0edGdNprMeZ1mD
	anEq0Pj/+ejlaqJ6itcSAAUhl1jZ/FZ4YpAlEmRT5a7Zu/kr6+qDFfoF0CdJXjxKK119YxT1o/ydb
	MWhedvwyvTzP3AIYm6/ZFxWBKNfx3V4Owdm9qsXJs9JUgQTbrYrXEM1X/hZo+J2QPSAf3N/E2nCkW
	l1yWQZMGn+EwksPZcsln4+Lpi2ffmGyia5gvtoZMp856HnLXWDm9n8su5aAtkc7iO3sOwKuSRWkN7
	tBA805fDzsr5Yzp0o//mfLsJw/TrUE9y3icym4zwD1b3XYvAE0gAYapfqlI+QxzSfbFmvBQLYFjOS
	5DjjHdhA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdniv-0000000DdTM-2bm1;
	Wed, 16 Dec 2026 12:03:09 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdniu-0000000DdTA-1yUa;
	Wed, 16 Dec 2026 12:03:08 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 137CB441E4;
	Wed, 16 Dec 2026 12:03:08 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AC1AC1F00936;
	Wed, 16 Dec 2026 12:03:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797422588;
	bh=Si32mwcirJg5pN4JsGTw8VBm8638/FIV3D+Z9QaJdDk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=YBHc5benWfTSfeC4prgxkffcV/74CQo7OSrIf4vsk1/30MDvnycsEqRrtxEXb4nQW
	 qrR1GqZXRlWfwrUlWfmrKPtbpkKO/DOgiDq6ENziS0zZqDt7M1oidBXSb19LZaCuET
	 baQ/kdpYztTjZO/C56u1plcX9MRwvKEDTuhiIalAXzqnKJPklqx8PL9s9XMdu+sJUg
	 XB/YFSK89Y0M8AtWR9npmP0At6dGjS48yjdJ+3RkH9NuorFlTG2o3VdbOM3W3mAUDQ
	 VlLsq0Kf8nWA2Z5qVYWXkk86w39Y/OI63KtUREBSE02e77kj+VcgnzgYB9S1tXzUaW
	 aFmnN/tHx0stg==
Date: Wed, 16 Dec 2026 12:03:02 +0000
From: Mark Brown <broonie@kernel.org>
To: Valerio Setti <vsetti@baylibre.com>
Cc: Jerome Brunet <jbrunet@baylibre.com>,
	Liam Girdwood <lgirdwood@gmail.com>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>,
	linux-sound@vger.kernel.org, devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org, linux-kernel@vger.kernel.org,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: Re: [PATCH v6 0/7] ASoC: meson: gx: add base support for I2S audio
 input
Message-ID: <c18f254a-cdcb-4a1f-867c-0130a2003e70@sirena.org.uk>
References: <20261216-audin-v6-0-8589dad916ff@baylibre.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
In-Reply-To: <20261216-audin-v6-0-8589dad916ff@baylibre.com>
X-Cookie: Auction:
X-BeenThere: linux-amlogic@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-amlogic.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-amlogic/>
List-Post: <mailto:linux-amlogic@lists.infradead.org>
List-Help: <mailto:linux-amlogic-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-amlogic>,
 <mailto:linux-amlogic-request@lists.infradead.org?subject=subscribe>
Content-Type: multipart/mixed; boundary="===============7919782236037026703=="
Sender: "linux-amlogic" <linux-amlogic-bounces@lists.infradead.org>
X-Spam-Status: No, score=-5.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


--===============7919782236037026703==
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="DD9gsmErsfIPqidT"
Content-Disposition: inline


--DD9gsmErsfIPqidT
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Wed, Dec 16, 2026 at 12:16:18PM +0100, Valerio Setti wrote:
> This series is the 2nd part of the initial RFC [1] proposed to add audio
> input support to the Meson GX SoCs. After the AIU reshaping series [2] that
> has recently been merged, this one adds the audio input path itself.

This doesn't apply against current code, please check and resend.

--DD9gsmErsfIPqidT
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsiffUACgkQJNaLcl1U
h9CFZgf/ehooB4pIrDG0bSlINAqkfPSMX34K865EXs80QhLo75GwDPH0/iLCuOU9
07V9NSD6vtMotEvkiFSQm8L4618hB224K9y9CDyRxBs7TPgsOCaZJXgqjLm2znR3
zR9nX8wtxKRexxjmsUAP/MoEQW4YzVeELObBkW9sxqOPYxpDNKv4/ccu6XJwNoBP
uqNbyisnV7QdkqG0g4ttFoDRyuHjvjy8g+VMqHopc1xm6DjipVzCxY5F4GXyWpFP
4YJkx740I+KSp6BYuXd6AKj2bu43Si1IQppyipRaxxKEAHRq3lzi0mjcIrfht9SB
VM8E1vfUo5G4BwmQ2DXBk70Ck5TiLA==
=xN0g
-----END PGP SIGNATURE-----

--DD9gsmErsfIPqidT--


--===============7919782236037026703==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic

--===============7919782236037026703==--

