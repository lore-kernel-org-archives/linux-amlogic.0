Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08AC8606A332
	for <linux-amlogic@archiver.kernel.org>; Thu,  3 Dec 2026 20:10:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=RkBYEPC6;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=A9rHzGJG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=MzXHu4e5UH1Jh4ENLdnA7WM3MPR68+otJvPfwtth5yc=; b=RkBYEPC60nh2Eim6Ay+tRZF6Ko
	2L/kzo736tHuLNo3xlOgXyFPMfJw5KVoqJGOHsJCrUR+FAJS/UyZQ/cuaz0Wi85evKq+qRThZlCEo
	zf17Q+JclNJ/blpIlEOKmHhLmcI5vpuzwYhWppelUctZ6uvczeVym6SnpnUjAKo7TwZCeWoiEMdhZ
	3GQr5IwUP+HkRjtUOD4BA4PbroNfEQS5BceBxoNFP1d9G0exMi0LKsv84sMXreVrAXe95lhxuNWLY
	tXcDdQM3LtNvvjesB14vYYcarenE3987rV97djD0Hvh7FiHqNPmzo+Tog87sTXh9/rrqlga6yZQYY
	+pRz0USQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZD81-0000000Fuvq-0KB6;
	Thu, 03 Dec 2026 20:10:05 +0000
Received: from mail-ua1-x932.google.com ([2607:f8b0:4864:20::932])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZD7q-0000000Fut6-2f0C
	for linux-amlogic@lists.infradead.org;
	Thu, 03 Dec 2026 20:09:57 +0000
Received: by mail-ua1-x932.google.com with SMTP id a1e0cc1a2514c-990703f817fso42499241.1
        for <linux-amlogic@lists.infradead.org>; Thu, 03 Dec 2026 12:09:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796328593; cv=none;
        d=google.com; s=arc-20260327;
        b=rehhohxGaBZLr8X+AHmNLAlNBjFeyoY/sN0UO9Q21/z4dGBuxMQGACa8M/NCzxQc2B
         CsPh/zobnBZLaTCJxEn5wtzPPsKUd0d1QFHb198bjdERM9Of+cS0Q7BMZHQ4PqlvkzAo
         lQ8y6iobJxHMJNqTRvMyCxU5h8AnF8M6hFoM2hOkIPscVK44PsC4noLzA38s+ld9+Dvl
         XkOV0DeOcdBq4U6jD/uw1Bu2OlT1n308mnD+qk5nGYEQ4/QSJ3mgto3mfki6ek4SJGPP
         NbLPz9Xm9NfHwvodM5A3PxD96k2yj5yGKjp+xjUPK8ba3RIJdgsFQx1lWp2e/jmd97qU
         9bwA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=eMDKQqFW0bXdwpM28sYfX9nSPbbNGY21X3O4G+kqcm0=;
        fh=bjAYR1NiLwfBF8E9DjoYNR0Fg4kLLBj4QTDcju8c5XU=;
        b=g+XokQNd0ikTYQya8RuqfSxxrBV26TUBGm7gtIhfwoE3fToPeP/IT6EwrifKPazINH
         oFKoDck9i9OUmrEJ6UF7oO2IcEs7bVsQVugHLDPU+oj9bizfjy8onlHgzLUQhZntChiY
         6F2NKfpwTjvsMMZvxGghZWf6QRtGsO/ILqlEEnn6Utto0W2ES9uHWRaD81vAB3KY+F0N
         25bt9LXitEArmiiGvKX2L1QkPhoVWMXdmLzjwmeJqeCtP9MJThbOApISgoR+9JFTbenw
         yBPGcuwqn1n8gMWSB9+YuSjYvw3WsTfb6KzqE0FEWf6Vze599Zj+bfBpztmavYhXOIIB
         YQug==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796328593; x=1796933393; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=eMDKQqFW0bXdwpM28sYfX9nSPbbNGY21X3O4G+kqcm0=;
        b=A9rHzGJG0R0mOFhDxG+s9UsZ1RiPDE3wi3VMzUHYiG+5Q4bFAxUJN6rKgE9E8EbMaQ
         8mk+9/UYbLO9cDR6uIcwu636+6n0FhVmyJhYU1hwKGWtGofTGufUA/r0udOBRyoLZ6Ty
         P5wXAxHPXA+Qt9Xe7WhU7eNrZhZ4jx7ctdpBrh+DzgkreYpxx+66+ieeNXo+z06ZRubo
         LpzeXFGrWY1wG7yW5KFWhvAy5Ityqi1DL+6BvVED3INaevV+z2vE/1Ig+tIi7wCdh23x
         j4jNZLTJW9frFABLxDpvLVuJSfGY585MikmK6Wg2XjJrcotw8NysnqvL3uhZV4NE9GQV
         hdNw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796328593; x=1796933393;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eMDKQqFW0bXdwpM28sYfX9nSPbbNGY21X3O4G+kqcm0=;
        b=LiZc4xbbrbv35PwihrlDPFxXvzL4u0aWbivHa7nYGh0X0WKAlXN+Ak5M7sdvKZz5ws
         nsZw5FeAFHLCvPMps0oD2II3oi3s0Jif6KKtKjqy3lo9yzP25/JijRjUVxRV9zWt2JdH
         s1kkCZVMePIB1OquRniofxTdzSqPrifHyWZOd2URefVJdVYSxR+OiHm/OXyrPvghOfdD
         5PlJcpHB7jpeu+fOUXtuEX0aA2Wdv04w5dC6WgfwFMvDmVc5ohSTrRpY1m32ohKlsKS+
         yOWEeD3hdnF07kH1Y/pRM7Bx4Bmej9FvakWQaFak6HKetf8pGJt45h9QhdfJBHFkL/Vv
         bUDA==
X-Forwarded-Encrypted: i=1; AL+hErEAwxJ5X9bfyPf79qzs2wHJB6VC3RoYKZEIpYPy/gXqtSiR/W+w51IZ9LyZf5it3jl9QtEw00Q6EVaWPCKL@lists.infradead.org
X-Gm-Message-State: APuU4Z9+fK8hMlPaWakTqovsY69bgDf2wTV1F9y0oL6BSB55hR1rDFzX
	FpPbiVjcxfcKBQ7ZpE3B4ELbfTyTz7ln+gLXEfVGXiCPmvpQZzwjGmh1f/JTyW/hILln31etn89
	dI9BvVKhK+Qau6GZPxcME1VfsPzSVrWI=
X-Gm-Gg: AZFdTZfQi9+cgrEC6J5L/t9H3kRoCCt8cM+bTsxQkGWQpVT9B0qWPIU8xtSjdtjPcFR
	uSVX4OGKRlL2Klh5tUzOsXWueoGjBU2oUeYaF9m307HSmSnTu0dv3hZ86IAYKC8RLEvhbl3BfkL
	o7N9fS9Qvg5RL3RcPNidpATgk0s3orL/TNDaEIZQ8cRZBOUYZhyN4KYfNZxM6cg0bJKFpOY/tyh
	n+Tl3g5QAOrySYJBrkB8V7lIv5dec5VAGXMYTYEPzt923lTrYkNitzvukkGbJlITempl4SeMBEN
	HMhbXd066zA0PcPc05g27GFe52ZVOxGH3EkB6zgiXh7E/iTS6WfxTdRYwYHNIJbqhmD2NS2h+Kg
	bQ5/6x9GdtUQFp7UpfUEQzOzIUqjGJlOfsSfEjzeKS455pc3+3Vesr6k3PrJolqR2Bn9eJc4G3k
	4CGBpod+brNh3mPKPphmxklHYetpOAojroPwVmaWPsN3ATnG2cr4Kpq0dOWDhgFk3sjHrVy3NFM
	edfHJoO8rGX/YixwcYByvqe0x1OlB2r/XELzUTl9Gb7pY9SSDEa
X-Received: by 2002:a05:6102:688c:b0:7cc:2086:34c9 with SMTP id
 ada2fe7eead31-7d72b362702mr33150218137.2.1796328592908; Thu, 03 Dec 2026
 12:09:52 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261115-submit-rawnand-retained-handle-lifetime-v1-v5-0-cbc49c5c5e74@gmail.com>
 <87v75tc7i5.fsf@bootlin.com> <CADvTj4opS_oL0AZjL=eBArgpbqtyH-MQxxSC1KdTxDm88OXpKw@mail.gmail.com>
 <878q26k5g0.fsf@bootlin.com>
In-Reply-To: <878q26k5g0.fsf@bootlin.com>
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 3 Dec 2026 13:09:40 -0700
X-Gm-Features: Aa3M54qHvYpFHYQIjNc5ceWZrbPYnHT48Se0p15z3IHlqBKj54D8I5FNO--Xvro
Message-ID: <CADvTj4pTU2MKhv5Wzg98hQ73ksnXDTa7gOs+moOqdL-pfPci4Q@mail.gmail.com>
Subject: Re: [PATCH v5 00/58] mtd: rawnand: retain chip and controller state
 across removal
To: Miquel Raynal <miquel.raynal@bootlin.com>
Cc: Richard Weinberger <richard@nod.at>, Vignesh Raghavendra <vigneshr@ti.com>, linux-mtd@lists.infradead.org, 
	linux-kernel@vger.kernel.org, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	Srinivas Kandagatla <srini@kernel.org>, Tze Yee Ng <tze.yee.ng@altera.com>, 
	Richard Cochran <richardcochran@gmail.com>, Jonathan Lemon <jonathan.lemon@gmail.com>, 
	Vadim Fedorenko <vadim.fedorenko@linux.dev>, Yuqiang Sun <izaiahsun@gmail.com>, 
	Amit Kumar Mahapatra <amit.kumar-mahapatra@amd.com>, Luca Ceresoli <luca.ceresoli@bootlin.com>, 
	Bernhard Frauendienst <kernel@nospam.obeliks.de>, "Gustavo A. R. Silva" <gustavoars@kernel.org>, 
	Kees Cook <kees@kernel.org>, linux-hardening@vger.kernel.org, 
	Arseniy Krasnov <AVKrasnov@sberdevices.ru>, Boris Brezillon <bbrezillon@kernel.org>, 
	Brian Norris <computersforpeace@gmail.com>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
	linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev, 
	Samuel Holland <samuel@sholland.org>, Chen-Yu Tsai <wens@kernel.org>, 
	David Woodhouse <dwmw2@infradead.org>, Thomas Gleixner <tglx@kernel.org>, 
	Vitaly Wool <vitalywool@gmail.com>, David Woodhouse <David.Woodhouse@intel.com>, 
	Russell King <rmk+kernel@arm.linux.org.uk>, Mike Rapoport <rppt@kernel.org>, 
	Alexandre Torgue <alexandre.torgue@foss.st.com>, 
	Christophe Kerello <christophe.kerello@st.com>, Maxime Coquelin <mcoquelin.stm32@gmail.com>, 
	Jason Roberts <jason.e.roberts@intel.com>, Boris Brezillon <boris.brezillon@collabora.com>, 
	Michal Simek <michal.simek@amd.com>, Mason Yang <masonccyang@mxic.com.tw>, 
	Ramuthevar Vadivel Murugan <vadivel.muruganx.ramuthevar@linux.intel.com>, Lucas Stach <dev@lynxeye.de>, 
	Dmitry Osipenko <digetx@gmail.com>, Jonathan Hunter <jonathanh@nvidia.com>, linux-tegra@vger.kernel.org, 
	Stefan Agner <stefan@agner.ch>, Thierry Reding <thierry.reding@kernel.org>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
	Jorge Ramirez-Ortiz <jorge.ramirez@oss.qualcomm.com>, linux-mediatek@lists.infradead.org, 
	Matthias Brugger <matthias.bgg@gmail.com>, Heiko Stuebner <heiko@sntech.de>, 
	linux-rockchip@lists.infradead.org, Yifeng Zhao <yifeng.zhao@rock-chips.com>, 
	Alexandre Belloni <alexandre.belloni@bootlin.com>, Claudiu Beznea <claudiu.beznea@tuxon.dev>, 
	Nicolas Ferre <nicolas.ferre@microchip.com>, Keguang Zhang <keguang.zhang@gmail.com>, 
	linux-mips@vger.kernel.org, Shan-Chun Hung <schung@nuvoton.com>, 
	Jacky Huang <ychuang3@nuvoton.com>, Fabio Estevam <festevam@gmail.com>, Frank Li <Frank.Li@nxp.com>, 
	imx@lists.linux.dev, Pengutronix Kernel Team <kernel@pengutronix.de>, 
	Sascha Hauer <s.hauer@pengutronix.de>, Han Xu <han.xu@nxp.com>, 
	linux-renesas-soc@vger.kernel.org, 
	Wolfram Sang <wsa+renesas@sang-engineering.com>, Jerome Brunet <jbrunet@baylibre.com>, 
	Kevin Hilman <khilman@baylibre.com>, Liang Yang <liang.yang@amlogic.com>, 
	linux-amlogic@lists.infradead.org, 
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
	Neil Armstrong <neil.armstrong@linaro.org>, linux-arm-msm@vger.kernel.org, 
	Manivannan Sadhasivam <mani@kernel.org>, 
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, 
	Kamal Dasu <kamal.dasu@broadcom.com>, Piotr Wojtaszczyk <piotr.wojtaszczyk@timesys.com>, 
	Vladimir Zapolskiy <vz@mleia.com>, Harvey Hunt <harveyhuntnexus@gmail.com>, 
	Paul Cercueil <paul@crapouillou.net>, Maxim Levitsky <maximlevitsky@gmail.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_120954_721597_07BC36CB 
X-CRM114-Status: GOOD (  38.90  )
X-Spam-Score: -1.9 (-)
X-BeenThere: linux-amlogic@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-amlogic.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-amlogic/>
List-Post: <mailto:linux-amlogic@lists.infradead.org>
List-Help: <mailto:linux-amlogic-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-amlogic>,
 <mailto:linux-amlogic-request@lists.infradead.org?subject=subscribe>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "linux-amlogic" <linux-amlogic-bounces@lists.infradead.org>
X-Spam-Status: No, score=-0.8 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gVGh1LCBEZWMgMywgMjAyNiBhdCAzOjQ24oCvQU0gTWlxdWVsIFJheW5hbCA8bWlxdWVsLnJh
eW5hbEBib290bGluLmNvbT4gd3JvdGU6Cj4KPiBIaSwKPgo+ID4+IE1heWJlIHRoZSBwcm9ibGVt
IGlzIE1URCByZWZjb3VudGluZz8gTWF5YmUgdGhlIHByb2JsZW0gaXMgdGhlIGRldm1fCj4gPj4g
b3JkZXJnaW5nPyBJIGRvbid0IGtub3csIEkgaGF2ZW4ndCBsb29rZWQgaW4gZGVwdGggYXQgYWxs
IHRoZQo+ID4+IHBhdGNoZXMuIEJ1dCB0aGUgY3VycmVudCBhcHByb2FjaCBpcyBjbGVhcmx5IG5v
dCBhY2NlcHRhYmxlLgo+ID4KPiA+IFRoZSBpc3N1ZSBpcyB3aGF0IHRoZSBNVEQgcmVmZXJlbmNl
IG93bnMuIFRoZSBjaGFuZ2UgaW4gWzFdIGRlZmVycyBNVEQKPiA+IGNvcmUgY2xlYW51cCB1bnRp
bCB0aGUgbGFzdCByZWZlcmVuY2UgaXMgZHJvcHBlZC4gSW4gcmF3IE5BTkQsIHRob3VnaCwKPiA+
IHRoZSBtdGRfaW5mbyBpcyBlbWJlZGRlZCBpbiB0aGUgbmFuZF9jaGlwLiBBbiBNVEQgcmVmZXJl
bmNlIGRvZXNuJ3QKPiA+IGtlZXAgdGhlIGRyaXZlcidzIGFsbG9jYXRpb24gY29udGFpbmluZyB0
aGF0IGNoaXAgYWxpdmUuIFJlb3JkZXJpbmcKPiA+IGRldnJlcyBjbGVhbnVwIGNhbid0IHByb3Rl
Y3QgYSBjbG9zZSB0aGF0IGhhcHBlbnMgYWZ0ZXIgZGV0YWNoLgo+ID4KPiA+IE9uZSB3YXkgdG8g
a2VlcCB0aGUgZml4IGluIHRoZSBjb3JlIHdvdWxkIGJlIHRvIGdpdmUgY29uc3VtZXJzIGFuIE1U
RAo+ID4gb2JqZWN0IHdob3NlIHN0b3JhZ2UgaXMgc2VwYXJhdGUgZnJvbSB0aGUgY2hpcC4gQXQg
dW5yZWdpc3RlciwgdGhlIGNvcmUKPiA+IGNvdWxkIGRpc2Nvbm5lY3QgdGhhdCBvYmplY3QgZnJv
bSB0aGUgZHJpdmVyIGFuZCBkcmFpbiBvcGVyYXRpb25zIHRoYXQKPiA+IGFscmVhZHkgaGF2ZSBh
Y2Nlc3MgdG8gaXQsIG11Y2ggbGlrZSBOVk1FTSBkb2VzIGZvciBwcm92aWRlciBvcGVyYXRpb25z
Cj4gPiBbMl0uIFRoZSBkcml2ZXIgY291bGQgdGhlbiBmcmVlIGl0cyBwcml2YXRlIHN0YXRlLiBS
ZWFkcyBhbmQgd3JpdGVzIG9uCj4gPiB0aGUgb2xkIGZpbGUgd291bGQgcmV0dXJuIC1FTk9ERVYs
IGFuZCBjbG9zZSB3b3VsZCBkcm9wIHRoZSByZWZlcmVuY2UKPiA+IHdpdGhvdXQgY2FsbGluZyB0
aGUgZHJpdmVyLiBUaGUgbWFpbiBjaGFuZ2UgZm9yIHJhdyBOQU5EIGlzIHRoYXQgaXQKPiA+IGNv
dWxkIG5vIGxvbmdlciByZWNvdmVyIHRoZSBjaGlwIGZyb20gdGhlIGNvbnN1bWVyJ3MgbXRkX2lu
Zm8gYnkKPiA+IGFzc3VtaW5nIG9uZSBpcyBlbWJlZGRlZCBpbiB0aGUgb3RoZXIuCj4KPiBXZSBh
bHJlYWR5IGhhdmUgaGVscGVycyAobmFuZF90b19tdGQsIG10ZF90b19uYW5kKSBkb2luZyB0aGF0
LCBzbyB0aGUKPiB0cmFuc2l0aW9uIGNvdWxkIGJlIHJhdGhlciBzbW9vdGguIEJ1dCBzdG9yaW5n
IHRoZSBmcmFtZXdvcmsgZGV2aWNlIGluCj4gdGhlIGRyaXZlciBkYXRhIGlzIHZlcnkgY29tbW9u
IHByYWN0aWNlLCBzbyB0aGVyZSBtdXN0IGJlIGFub3RoZXIgd2F5IHRvCj4gaGFuZGxlIHRoZSBw
cm9ibGVtLgoKVGhvc2UgaGVscGVycyBnaXZlIHVzIGEgcGxhY2UgdG8gY2hhbmdlIHRoZSBsYXlv
dXQgaWYgbmVlZGVkLiBFbWJlZGRpbmcKbXRkX2luZm8gaXMgZmluZSBhcyBsb25nIGFzIGFuIE1U
RCByZWZlcmVuY2Uga2VlcHMgdGhlIGVuY2xvc2luZwphbGxvY2F0aW9uIGFsaXZlLiBXaXRoIGEg
ZGV2bS1hbGxvY2F0ZWQgbmFuZF9jaGlwLCB1bmJpbmQgY2FuIGZyZWUgdGhlCmNoaXAgd2hpbGUg
YW4gb3BlbiBmaWxlIHN0aWxsIGhvbGRzIGEgcmVmZXJlbmNlIHRvIGl0cyBtdGRfaW5mby4KCj4g
PiBUaGUgb3RoZXIgd2F5IHRvIGZyZWUgdGhlIGNoaXAgYXQgcmVtb3ZhbCBpcyB0byBrZWVwIHRo
ZSBjdXJyZW50IGxheW91dAo+ID4gYW5kIGhhdmUgZXZlcnkgY29uc3VtZXIgZHJvcCBpdHMgTVRE
IHBvaW50ZXIgYXQgdW5yZWdpc3Rlci4KPgo+IFRoZXJlIGlzIGFscmVhZHkgYW4gbXRkX3VucmVn
aXN0ZXIqIGNhbGwsIHNvIHRoYXQgd291bGQgYmUgcHJldHR5IHNlbGYKPiBjb250YWluZWQuCgpV
bnJlZ2lzdGVyIGFscmVhZHkgbm90aWZpZXMgTVREIHVzZXJzLCBidXQgaXQgZG9lc24ndCBkaXNj
b25uZWN0IHRoZQpwb2ludGVyIHNhdmVkIGJ5IG10ZGNoYXJfb3BlbigpLiBFdmVuIGEgd3JpdGFi
bGUgZmQgdGhhdCBuZXZlciBpc3N1ZWQgYQp3cml0ZSBjYWxscyBtdGRfc3luYygpIG9uIGNsb3Nl
LiBPbiByYXcgTkFORCB0aGF0IHRha2VzIHRoZSBjaGlwIGFuZApjb250cm9sbGVyIGxvY2tzLiBT
a2lwcGluZyB0aGUgc3luYyBhbG9uZSB3b3VsZG4ndCBmaXggaXQgZWl0aGVyOgpwdXRfbXRkX2Rl
dmljZSgpIHN0aWxsIG5lZWRzIGEgdmFsaWQgTVREIG9iamVjdC4KCj4gPiBUaGF0IGNvdWxkCj4g
PiB3b3JrIGZvciBtdGRjaGFyLCBidXQgaXQgd291bGQgYWxzbyBoYXZlIHRvIGNvdmVyIGluLWtl
cm5lbCBjb25zdW1lcnMKPiA+IHN1Y2ggYXMgVUJJLiBGaXhpbmcgdGhlIGNsb3NlIHBhdGggYWxv
bmUgd291bGRuJ3QgYmUgZW5vdWdoLgo+ID4KPiA+IEEgc2hhcmVkIGFsbG9jYXRpb24gaGVscGVy
IG9yIGEgcGVyLXByb3ZpZGVyIHJlZmVyZW5jZSwgYXMgcHJvcG9zZWQgZm9yCj4gPiBTUEkgTk9S
IFszXSwgd291bGQga2VlcCB0aGUgYWxsb2NhdGlvbiB1bnRpbCB0aGUgbGFzdCBwdXQuIFRoYXQn
cyBub3QgYQo+ID4gcGVybWFuZW50IGxlYWssIGJ1dCBhbiBpZGxlIGZpbGUgY291bGQgc3RpbGwg
cGluIGRyaXZlci1wcml2YXRlIG1lbW9yeQo+ID4gaW5kZWZpbml0ZWx5Lgo+Cj4gV2hhdCdzIHRo
ZSBwcm9ibGVtPyBJc24ndCB0aGF0IG5vcm1hbCBiZWhhdmlvcj8gSWYgdGhlcmUgaXMgYW4gdXNl
ciwKPiB0aGVyZSBpcyBhbiB1c2VyLiBJIGRvbid0IGdldCB3aHkgdGhhdCdzIGEgcHJvYmxlbS4K
Ckl0IGlzIG5vcm1hbC4gQnkgImluZGVmaW5pdGVseSIgSSBtZWFudCB0aGF0IHVzZXJzcGFjZSBk
ZWNpZGVzIHdoZW4gdG8KY2xvc2UgdGhlIGZkLCBub3QgdGhhdCByZXRhaW5pbmcgdGhlIG1lbW9y
eSBpcyBhIGxlYWsuIEZvciByODUyLCBpdCdzCmZpbmUgZm9yIGFuIGZkIHRvIGtlZXAgc29tZSBt
ZW1vcnkgZm9yIGFuIGVqZWN0ZWQgY2FyZC4gV2hhdCBtYXR0ZXJzIGlzCnRoYXQgaXQgY2FuIGJl
IGNsb3NlZCBzYWZlbHkgYW5kIGNhbid0IHJlYWQgb3Igd3JpdGUgYSByZXBsYWNlbWVudCBjYXJk
LgoKPiA+IFdhaXRpbmcgZm9yIHRoZSBsYXN0IHB1dCBkdXJpbmcgcmVtb3ZhbCB3b3VsZCBpbnN0
ZWFkIGxldAo+ID4gdGhlIHNhbWUgZmlsZSBibG9jayByZW1vdmFsIGluZGVmaW5pdGVseS4KPiA+
Cj4gPiBXb3VsZCBpdCBtYWtlIHNlbnNlIHRvIHB1cnN1ZSB0aGUgY29yZS1vd25lZCBNVEQgb2Jq
ZWN0LCBzbyBhbiBvcGVuCj4gPiBmaWxlIGNhbiBzdXJ2aXZlIHJlbW92YWwgd2l0aG91dCBrZWVw
aW5nIGFueSBkcml2ZXItcHJpdmF0ZSBtZW1vcnkKPiA+IGFsaXZlPwo+Cj4gWW91IGNhbiB0cnks
IGJ1dCBJIHdpbGwgZGVmaW5pdGVseSBkaXNjYXJkIHYxJ3MgaWRlYS4KClRoZSByZWFzb24gdG8g
dHJ5IGEgY29yZS1vd25lZCBNVEQgb2JqZWN0IGlzIHRvIGtlZXAgdGhlIGNvbnRyb2xsZXIKZHJp
dmVycycgZXhpc3RpbmcgZGV2bV8gY2xlYW51cC4gVW5yZWdpc3RlciBjb3VsZCBzdG9wIG5ldyBv
cGVyYXRpb25zCmZyb20gcmVhY2hpbmcgdGhlIGRyaXZlciBhbmQgZHJhaW4gdGhvc2UgYWxyZWFk
eSBpbiBwcm9ncmVzcy4gVGhlIG9sZApmZCBjb3VsZCB0aGVuIGtlZXAgdGhlIGRpc2Nvbm5lY3Rl
ZCBvYmplY3QgdW50aWwgY2xvc2UsIHdpdGhvdXQgbWFraW5nCnJlbW92YWwgd2FpdCBmb3IgdGhh
dCBjbG9zZS4KCj4KPiBUaGFua3MsCj4gTWlxdcOobAoKX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX18KbGludXgtYW1sb2dpYyBtYWlsaW5nIGxpc3QKbGludXgt
YW1sb2dpY0BsaXN0cy5pbmZyYWRlYWQub3JnCmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21h
aWxtYW4vbGlzdGluZm8vbGludXgtYW1sb2dpYwo=
