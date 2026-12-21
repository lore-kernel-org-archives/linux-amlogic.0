Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D4BA606A33F
	for <linux-amlogic@archiver.kernel.org>; Mon, 21 Dec 2026 19:56:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=rZdryPq6;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EnEdHpsF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	In-Reply-To:MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:
	Reply-To:Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date
	:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ADoZ2Uu9BF+WL/x5C6iC4EUMiGTTYsJOLCIuU616EzQ=; b=rZdryPq6gcK9EtTceInD09pPsf
	nwBB4DR0QxMcYXRFOgIWPQLwB2AYlo72rxKHmLHXd9vjcMXIn109yhQa8n3TL/rS6tX55dNBw2BgW
	KOsb2bge3dtxI4lVf9T95xIwAH816jKfAj42XTIEvgBu4ae3seFVKKPWrYaGIsHeJ7xIoUBGS27kH
	0d6heWrLbAJc8uRMWlG62EUk9cpVf962tbhn29bb9YdZXZevMqCQxKAYwGXJNE1E2nKSrCP129kSu
	Hhlbe7sQ9XyTzaI9yBLCyW9DmAKMmedhywPNoP2r5h7Bkw+/q1PFaQe9xi0VtF3/1fF/J+Tfcw+Oy
	ly/wf0Fg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfjUZ-0000000994K-3Tbm;
	Mon, 21 Dec 2026 19:56:19 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfjUY-0000000994A-0kJt;
	Mon, 21 Dec 2026 19:56:18 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 9C0B542EF2;
	Mon, 21 Dec 2026 19:56:17 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A95CD1F000D9;
	Mon, 21 Dec 2026 19:56:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797882977;
	bh=+O50w6Rb1B8gyj9j6pWKpgKZgGzze7sfFkg0TvUpiW8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=EnEdHpsFCTQE6vJSyDMio1lWM0RLZ0SSVf9dCTddWcDFDMKi+xCQcgd6FgCRoivN4
	 rqsGBn8/sjikkhc5iicZXtLxon53mDnkd3g0QJAqwsbYk8uVViFrO4HJ5XuZiTM0zQ
	 uWF3dS8bD6SDHAvtyJivQVroXqT5v7yiyp2Yz3uGsrRVgKnuMNKLqJhvZ0BOJqZynk
	 CQowVJWbM5UyU0Unk1t0On+OWsrBNJ3FL9VvwHIS3cDahE6gJFVitQWUyWenzF0xiN
	 4UJyYUSYEQKcoRbG4Sv0j5WJmxmg5cYHp09yAWfVMhT0Cf51ZTzzdbMCDQpwePuDqc
	 v4Fb3h14tnmEg==
Date: Mon, 21 Dec 2026 19:56:12 +0000
From: Conor Dooley <conor@kernel.org>
To: msingh2127@gmail.com
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org,
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org
Subject: Re: [PATCH] dt-bindings: serial: amlogic,meson-uart: Add Amlogic SC2
Message-ID: <20261221-driller-smite-c143989de65d@spud>
References: <20261221-sc2-uart-v1-1-8e735643e1c2@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
In-Reply-To: <20261221-sc2-uart-v1-1-8e735643e1c2@gmail.com>
X-BeenThere: linux-amlogic@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-amlogic.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-amlogic/>
List-Post: <mailto:linux-amlogic@lists.infradead.org>
List-Help: <mailto:linux-amlogic-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-amlogic>,
 <mailto:linux-amlogic-request@lists.infradead.org?subject=subscribe>
Content-Type: multipart/mixed; boundary="===============8993515367390417981=="
Sender: "linux-amlogic" <linux-amlogic-bounces@lists.infradead.org>
X-Spam-Status: No, score=-15.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============8993515367390417981==
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="LXAq0wLJcxCIxgPB"
Content-Disposition: inline

--LXAq0wLJcxCIxgPB
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 21, 2026 at 09:38:20AM +0000, Mayank Raut via B4 Relay wrote:
> From: Mayank Raut <msingh2127@gmail.com>
>=20
> The Amlogic SC2 (S905X4) UART supports the same divide-by-two mode
> for the crystal clock as S4. Use amlogic,meson-s4-uart as the fallback
> so the existing driver can select this mode for baud rate generation.
>=20
> Link: https://nest-open-source.googlesource.com/manifest_repos/kernel/+/3=
826944a9160b6e9b8cc883d9696bc516f4cf019/drivers/amlogic/uart/meson_uart.c#3=
49

Again, pointless citation. Random links to downstream drivers prove
nothing.
Get rid of it if you respin.
Acked-by: Conor Dooley <conor.dooley@microchip.com>
pw-bot: not-applicable

> Signed-off-by: Mayank Raut <msingh2127@gmail.com>
> ---
> The Amlogic SC2 (S905X4) is a sibling of the S4 (S905Y4/S805X2) with the
> same peripheral register map for most blocks. Mainline has no SC2
> support yet; this is part of a set of small series adding it, ending
> with the SC2 SoC and Jio JMSC200A board device trees.
>=20
> Testing: Built on next-20261217 with the combined SC2 series.
> The revised device tree has not yet been booted on the board.
>=20
> Tool use: Claude (Anthropic) and GPT (OpenAI) assisted with porting,
> builds, hardware tests and drafting these notes.
> ---
>  Documentation/devicetree/bindings/serial/amlogic,meson-uart.yaml | 1 +
>  1 file changed, 1 insertion(+)
>=20
> diff --git a/Documentation/devicetree/bindings/serial/amlogic,meson-uart.=
yaml b/Documentation/devicetree/bindings/serial/amlogic,meson-uart.yaml
> index a2702319685d..037d73e38c29 100644
> --- a/Documentation/devicetree/bindings/serial/amlogic,meson-uart.yaml
> +++ b/Documentation/devicetree/bindings/serial/amlogic,meson-uart.yaml
> @@ -60,6 +60,7 @@ properties:
>                - amlogic,s6-uart
>                - amlogic,s7-uart
>                - amlogic,s7d-uart
> +              - amlogic,sc2-uart
>                - amlogic,t7-uart
>            - const: amlogic,meson-s4-uart
> =20
>=20
> ---
> base-commit: 4ec6bc80cce1534fe02ad10f031a47952b7affa7
> change-id: 20261221-sc2-uart-5d385a5ccc2c
>=20
> Best regards,
> -- =20
> Mayank Raut <msingh2127@gmail.com>
>=20
>=20

--LXAq0wLJcxCIxgPB
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCaymEXAAKCRB4tDGHoIJi
0r0UAP0Uav9Xfq+N9PjJKO5iqhqxlz97Wz9SUKRDK6hAmzljVQEAwoBYcCAe/lVk
Sb9sIBqRGuhNX95CY5IooL+whSfPDww=
=Q4M7
-----END PGP SIGNATURE-----

--LXAq0wLJcxCIxgPB--


--===============8993515367390417981==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic

--===============8993515367390417981==--

