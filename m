Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D9F1606A32C
	for <linux-amlogic@archiver.kernel.org>; Mon, 30 Nov 2026 12:58:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=J66NZgiJ;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=E5Nto/zg;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=thegoodpenguin-co-uk.20260707.gappssmtp.com header.i=@thegoodpenguin-co-uk.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=J1V63MvQ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Obh+ajvc5S3KRHKoUMQ1ErZIzYArMfZPFQEuUGhCMyo=; b=J66NZgiJanlQ3TPzRvFg4XAVMg
	CEZK6R9LwmOzJknIZiX0/0l8it4d26GRmz8glnbAffV3dsVz5IULzovlj9hgBXwEMiFl4B0y1kyYi
	cVyrWD8jWPrCkqJwl5djDStSlZoTvWx7Ei0OgkKsIATa9wb0P+ETCW3noG54d0w9HhoIpQPQnDChB
	ftwqwtDjGHkUytp0AOENXdt8ywaBwuJ1MjHa6kCBKsbQGX1o8llydzTvHlGji5S9XTUELADtZWUKu
	l90k2ZbEEHibJ2wn+NO/jR/WpwdEM+SRiosbaVbFeZV/pNFpNcTt34NOqvGIZeAOecjyz2TslS8aq
	QSlBUz+g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY0xT-00000004aZX-0tMI;
	Mon, 30 Nov 2026 12:58:16 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY0x2-00000004aKL-2KoE
	for linux-amlogic@bombadil.infradead.org;
	Mon, 30 Nov 2026 12:57:48 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Type:Cc:To:Subject:Message-ID:
	Date:From:In-Reply-To:References:MIME-Version:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=YJg9F6H2ay73Udff2CQwnSh3MRlBU9xqcOvKh4zq5eY=; b=E5Nto/zga/mCb+YaVYAsHs38T3
	rHHRY9zjLRAG7dSruyxBOTnBHIbfe4hyKGfkqD3r55UZrHV+4kWTIkgHsK4q9cM9ctBbk02GCsRst
	QGcu3K/58klXJYpmm2ul7TXEPlWUbpXYfTbmHdWzUiuLTyCgs1E2WLlJwoWEMOv1VmIvwShpZmb22
	PYEVXyGNjf4ixHAMDHX3G61r765nWEBue0oLvW1rZjrBCSMsAzO1mfMzVGCx2CVTjtDaCpf8XEAs+
	u9al0kHeBsqTKa0UiijwuCh2fI5ZqKnb0WZzC9IQHQ7nuOfeBEBCcNgx0dvqKpHQGPeIJna+6MIcQ
	8+S5kBvw==;
Received: from mail-qv1-xf2d.google.com ([2607:f8b0:4864:20::f2d])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY0wy-00000009ti3-2ggT
	for linux-amlogic@lists.infradead.org;
	Mon, 30 Nov 2026 12:57:46 +0000
Received: by mail-qv1-xf2d.google.com with SMTP id 6a1803df08f44-9215934a14cso85556616d6.0
        for <linux-amlogic@lists.infradead.org>; Mon, 30 Nov 2026 04:57:43 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796043462; cv=none;
        d=google.com; s=arc-20260327;
        b=oWt9FszHOc9CBJt7P1QeD6CZxfOsUAGXghtB/j/08M1zft56CNvrXLoDsNijukuy0X
         qZzCsZwBOtPciW5OWB4lMuTu6KpDKGIlQOpbe1QyqmtXZGvX3gunjr/SWmhvOrswftls
         mpz4ymWfvffWf5Lvx42yioSXaCDHzQhq6XoniTN5Qjokpvf9zpoH3nMWBfzZRvZLRhAI
         Xka/yhIxLEMuhR5li59L9kvMJTUnVuo7tC0NLob99rA6Y0Thjv2i0Rq7To6RFJig5BtZ
         twZIKlqi30AtMmcii2Vhj5uX/j52f1GQtTpBl9f5gidODKaGhs2q11zbq2IB1f+iWYCu
         8Yxg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=YJg9F6H2ay73Udff2CQwnSh3MRlBU9xqcOvKh4zq5eY=;
        fh=yBVSvH5/ZCZvFBEFGZk7u0bSyfQut81SDdxouXruZWo=;
        b=QKQ80aCazjDku5zZ8JPVk8XhXqibZlhPnMcxnXbpW5Bs1AX4GD+qbpWRn1D+U2LIjS
         eSyVCkS/FExRSStt8y0drSpYxbNcKavPszhQlMj6as7KcjdEmQf0sCTRBfEkarbxH5LF
         64kGO5dF3jhL2XgYD1Y+O+gd4k7bKkxxtF02MHy/+O7E9uuAW9ulQAivQsoCM6tcFZ7Z
         UmXuGvoDpjue3SYvHPioeQznzlMdr4dFlxnA5r1WMHryoGweqp4LmRXkjDqpgmRCMqek
         rhh2a0tZhblXbIQ0s0RoHAbZOvf6DKqqRvDBvJjAldqAWlrwkP6FKxddy7EBBr3BiT4Z
         NtIw==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=thegoodpenguin-co-uk.20260707.gappssmtp.com; s=20260707; t=1796043462; x=1796648262; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YJg9F6H2ay73Udff2CQwnSh3MRlBU9xqcOvKh4zq5eY=;
        b=J1V63MvQp69cf3ZCBu9y3F2nz6/9O6CAjsTo2JjP+Fm41GjmC7Ux8KggT7HGzuD3CY
         ZNdfb54xdUkQmYN/wiYNs0RtFxjp046VlW1fxS45Kt2MKTKnttypA4+6MkLVknfrD//Q
         9xMqf0+ehXMv+JgDtrv1fyVABG9ClqcRLKEffVtK/COn98JDJpGSiRHv3oGG8zI7TRcf
         TWXpnGnzbBA/UXfNSPaa27o42CX8nAB6WLVys3x4IGZb3QBLDFk6YjixboZOs0cH5TwX
         VdtzKfdO3DFLLDN+bgbGYSV0ZSNbWKN7Rfh9tBN3eUU12aKQ7rw0hOd/3IPteJEAelpT
         MJ+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796043462; x=1796648262;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=YJg9F6H2ay73Udff2CQwnSh3MRlBU9xqcOvKh4zq5eY=;
        b=rAbuXyFZ9dZIov2tFoPUtdHSEI8Ae1nFrPZH8ls9e4V1LrTXwfT+S1RJnNeehvSy4j
         TjvYmF8/cZB4ESXuMHyiMgp6/EC+2uHKJLh2UPnUsBw+RIRieLZiiINhHYgemo8a8m1h
         /bOeCV0djBVvJW1qnXhuAhZ416VMUd0kF0SD1OeL41gFERGAec6uzcQ0ikjOgRQrPCRt
         XGqPwONYwGrm2ms3ofPGlOXeYCgVgtR/vuV3nJV/kGIgYIHpscRfL63vRLuLYnouoe7L
         zBSGExBND+mg5TIGv08YJVXlzFMCP3eTkhER48lyyCPaMiu3UO7vviUJc0gNS93xKflq
         loKA==
X-Forwarded-Encrypted: i=1; AL+hErF4pN8eD9z//lCT2lzXGOXTsv83XPYn57Np9ofju9cWmosuODTkajkLP6Us+cq0dxu6Pq47SovG+KPHliwn@lists.infradead.org
X-Gm-Message-State: APuU4Z8BCx2KoU4/ncGnXoTErBwb3m2nHOa6bCUcYVKtMZnhhyLdYBEM
	3GGJxaMDpKgaeHLAwbueiLoIbpSvP2PHJFpGtZnv7eN7K6IDBRORCr9U8YiaI4a9POSCTw7zQMc
	wxRtERFRd39Zicj/klwQIouELhEqo4npZ5BDED3x0zA==
X-Gm-Gg: AZFdTZfg1oR9L6Gwh2KgXJn+vRUNEaEEyD5WGFrdez63RH3+LBdtYt1i2sx02O5G47W
	BTBhbwjBLk665Ag28HOlDfX52Hp4jeoHh4+8xvEdWDVDPt3BwQYc1RewyMRzutljo8WvPBdYTGY
	EQtzRHc9NW9lWh29APZVE2FAqbocadWMqMGP/eiuzQc9UF+J2XJtTe3a/lu6TLY3H4wPP2yPW4H
	twQQ+2j4RSy9Ig/1FksHSetlV5UkOQ7GElYVbyKmyypzdcRfep6QmRteaEASYn1vC4ZSiSjf+IA
	adfPvnioylsTu5k5jJ+Jv1VW3yfOEQSIPSsRcL+MSaD9IB05s7dOUkZLFAMTREk3wY0WS0HvJPe
	1pmTyQOPv17niwF+xjFJSxNI0PTefmRR5PaiBF82AByUHjMmZjLDyoJkvQ0WW2rlvgujD7zqmv0
	7uLd+2lCyzX8AykGjglPujjfkAMY/0Lzk=
X-Received: by 2002:a05:6214:3a83:b0:921:30d0:14c1 with SMTP id
 6a1803df08f44-92134a5d8b5mr642493416d6.28.1796043461809; Mon, 30 Nov 2026
 04:57:41 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261125-acpi-mtd-v1-0-42ad2f645bee@thegoodpenguin.co.uk>
 <20261125-acpi-mtd-v1-2-42ad2f645bee@thegoodpenguin.co.uk> <DN8E7IDQ3FMA.C1F6Q88WCQJV@kernel.org>
In-Reply-To: <DN8E7IDQ3FMA.C1F6Q88WCQJV@kernel.org>
From: Pawel Zalewski <pzalewski@thegoodpenguin.co.uk>
Date: Mon, 30 Nov 2026 12:57:30 +0000
X-Gm-Features: Aa3M54oukolaST3QxU3isSbw9kbduP0DGCi_etP6gp1oqynrtkV2EP5aXXJAc6M
Message-ID: <CAA6zWZL4eO4cyyi6M2eEyuqaae7EaOSiiw3RLv_rW4j-t5vJag@mail.gmail.com>
Subject: Re: [PATCH 02/10] mtd: spi-nor: Use named initializers for spi_device_id
To: Michael Walle <mwalle@kernel.org>
Cc: Miquel Raynal <miquel.raynal@bootlin.com>, Richard Weinberger <richard@nod.at>, 
	Vignesh Raghavendra <vigneshr@ti.com>, Pratyush Yadav <pratyush@kernel.org>, 
	Takahiro Kuwano <takahiro.kuwano@infineon.com>, Vladimir Zapolskiy <vz@mleia.com>, 
	Robert Jarzmik <robert.jarzmik@free.fr>, Alexander Usyskin <alexander.usyskin@intel.com>, 
	Joern Engel <joern@lazybastard.org>, Madhavan Srinivasan <maddy@linux.ibm.com>, 
	Michael Ellerman <mpe@ellerman.id.au>, Nicholas Piggin <npiggin@gmail.com>, 
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>, "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>, 
	Shrikanth Hegde <sshegde@linux.ibm.com>, Michal Simek <michal.simek@amd.com>, 
	Nicolas Ferre <nicolas.ferre@microchip.com>, 
	Alexandre Belloni <alexandre.belloni@bootlin.com>, Claudiu Beznea <claudiu.beznea@tuxon.dev>, 
	Brian Norris <computersforpeace@gmail.com>, Kamal Dasu <kamal.dasu@broadcom.com>, 
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, 
	William Zhang <william.zhang@broadcom.com>, Anand Gore <anand.gore@broadcom.com>, 
	Kursad Oney <kursad.oney@broadcom.com>, Florian Fainelli <florian.fainelli@broadcom.com>, 
	=?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?= <rafal@milecki.pl>, 
	Ray Jui <rjui@broadcom.com>, Scott Branden <sbranden@broadcom.com>, Han Xu <han.xu@nxp.com>, 
	Paul Cercueil <paul@crapouillou.net>, Harvey Hunt <harveyhuntnexus@gmail.com>, 
	Keguang Zhang <keguang.zhang@gmail.com>, Piotr Wojtaszczyk <piotr.wojtaszczyk@timesys.com>, 
	Liang Yang <liang.yang@amlogic.com>, Neil Armstrong <neil.armstrong@linaro.org>, 
	Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, 
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
	Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, Frank Li <Frank.Li@nxp.com>, 
	Sascha Hauer <s.hauer@pengutronix.de>, Pengutronix Kernel Team <kernel@pengutronix.de>, 
	Fabio Estevam <festevam@gmail.com>, Manivannan Sadhasivam <mani@kernel.org>, Heiko Stuebner <heiko@sntech.de>, 
	Maxime Coquelin <mcoquelin.stm32@gmail.com>, Alexandre Torgue <alexandre.torgue@foss.st.com>, 
	Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
	Samuel Holland <samuel@sholland.org>, Stefan Agner <stefan@agner.ch>, Lucas Stach <dev@lynxeye.de>, 
	Thierry Reding <thierry.reding@kernel.org>, Jonathan Hunter <jonathanh@nvidia.com>, 
	Jacky Huang <ychuang3@nuvoton.com>, Shan-Chun Hung <schung@nuvoton.com>, 
	Tudor Ambarus <tudor.ambarus@linaro.org>, Linus Walleij <linusw@kernel.org>, 
	Kyungmin Park <kyungmin.park@samsung.com>, linux-mtd@lists.infradead.org, 
	linux-arm-kernel@lists.infradead.org, linuxppc-dev@lists.ozlabs.org, 
	imx@lists.linux.dev, linux-mips@vger.kernel.org, 
	linux-amlogic@lists.infradead.org, linux-kernel@vger.kernel.org, 
	linux-mediatek@lists.infradead.org, linux-arm-msm@vger.kernel.org, 
	linux-rockchip@lists.infradead.org, linux-stm32@st-md-mailman.stormreply.com, 
	linux-sunxi@lists.linux.dev, linux-tegra@vger.kernel.org, 
	=?UTF-8?Q?Uwe_Kleine=2DK=C3=B6nig?= <u.kleine-koenig@baylibre.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_125744_790981_5AE8AA4C 
X-CRM114-Status: GOOD (  12.88  )
X-Spam-Score: 0.0 (/)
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
X-Spam-Status: No, score=-3.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> Honestly, this is old legacy code and it's not expected that there
> will be any new entries. And I'm not sure this improves readability.
> Since they don't use the data pointers, this is not really needed
> for the conversion, correct?
Yes, that's correct. This patch is not crucial to complete the task
outlined in the cover letter; it's more for completeness to align with
other arrays and can be dropped. I do think it improved readability
but I do not really care if it goes in or not.

_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic
