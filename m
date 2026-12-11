Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 079C5606A325
	for <linux-amlogic@archiver.kernel.org>; Fri, 11 Dec 2026 09:10:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=uQGyIz+d;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=jS3bWHzs
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=DhinbAc5ATOSUT6GxTEYJIAPK3d1hurW4NdRwsVNW5c=; b=uQGyIz+d8pt6Yzlp9UCJj0t4Ug
	4WcJsRdorOfqRiKbMjCwQhf2GfkeAAEp+7nXfSTP7RmQofSKmaAQaKE/GSoK/dvc1ejG7dvy9aS7x
	7tvUBmoLRgZEN61Q+uNDtJi8fAGy9V9zv/VFTFrjNwVDtdRQROMnFvvrP1cYCj+J04u02x+eV41B+
	qL9HAPLgn2yzHF2AWNUbr+5mwkhuj6S81BjENCPOqDzGbIfphJpfIjWDAHNKrEHH6+dJVnr6qy0xj
	KTDQs8rL/gUxIMY2s1G+BGg92pNTkifDXXpCQBvQfvMKCYdsdotpL1N0bIgubnQwwG3+vVYjBsVav
	00EhwxRg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbwe2-000000009SH-3imH;
	Fri, 11 Dec 2026 09:10:26 +0000
Received: from mail-ej1-x634.google.com ([2a00:1450:4864:20::634])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbwe0-000000009QL-2ett
	for linux-amlogic@lists.infradead.org;
	Fri, 11 Dec 2026 09:10:26 +0000
Received: by mail-ej1-x634.google.com with SMTP id a640c23a62f3a-c5198302d38so80228166b.0
        for <linux-amlogic@lists.infradead.org>; Fri, 11 Dec 2026 01:10:23 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796980222; cv=none;
        d=google.com; s=arc-20260327;
        b=Je+Fh8A7NMhjUv0k7wr5BNzsbjodpilV7EvjAa0xlRppHB+FGo/BIx6emunzeuK5fO
         onJh+9ytN5yNYY0XZF84KuZNT0NdQzZZidxJMHYB1qygnMgZ5PSaBqQwFeBmUruY6UqH
         8HgWeFYzWzMHNAuyZJtaVXFgmG0PGRncw4Gp7mUrRkrwwoL0mFZxufX3xIqWtg+zZhAo
         oVCHLli5nh6wcLt22sdVrvNJb3nTyjvPBTfvWj9GGkESFHi52rX7VHJL8LTq1EWOakr9
         AdY4KM+MKDw9eU8+28nQ8+kAA9DlxNXnqG+l4OtmtR/XRpNptqFi8/ZZfEbx8+FOIk5b
         8+9w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Z1KNvsz3+5vhbyEriJD1wW1nrN6Z/BAQgoNlxzbD1Xc=;
        fh=yCYl0w5ajZJ2YHNoNYp0VKFRkVlytPGUj6ZtJEi8z4I=;
        b=JxM7WDShVLCwCBjPNJ9S50uAshQj2bwciJCSgrEXH79BT5iU3Fr54qbfml0p+JYv5E
         QHywpq2a04DoZBEcdzZ1YlksW3Yl5O2DV5SPydKiEMsqe2McRyC16ef23qSDyNgKYER7
         6NGcwItIwcLIPe3lgwfVSct/wa8wMkG7AJWohl67GS7fLp5lFppMHY0SCfL7itYYrzsT
         YPXWUwpEFk55KcFr7gy/6NvZEjUUFMAsTNorZCvSZMgYUPe8TvUlOh+E4Dbxwfu7zDH8
         XHkjSOY0L7yKHbQFZAn+lDkNdcgiUW4oMlZqLi7g9FB83mX0s9iATjIZEeCrJzjeqeBH
         q7AA==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=flipper.net; s=google; t=1796980222; x=1797585022; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Z1KNvsz3+5vhbyEriJD1wW1nrN6Z/BAQgoNlxzbD1Xc=;
        b=jS3bWHzs/q2/zV8+9AKGRqqu3Fp2G/LUNyasBFElu1XXQG21kyGcFZ1YbjfP+VI8kn
         AReW2caLfSNAVuRTDzn2SGJcHr3BM/xG8ORojIgnI2Ww3K4bvlxR1/y+e36YmeN1sWrn
         rkfNgm9zC9tnXjy/mfJOioB8ST+XP4QJHP/JJZATozKfC6jLqMXTQ553ftdTjLPvZCkK
         V3qV7IumPX5OL3ivsRFC+UoOIcb1UpsYQwR9O41Kf3qAAOhjpe5a3UjrPdKTuwIQQsJg
         Pyy7wwyN0vkyvV7QVZSd+F1roQ19nL7J2mMaGM5wppDKX7IPHaBk6DDkDJsmXpOibpgL
         13uA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796980222; x=1797585022;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Z1KNvsz3+5vhbyEriJD1wW1nrN6Z/BAQgoNlxzbD1Xc=;
        b=UD1NcpfEPsKNHrGjoe6J4aKfv/Dyw4YnRxmUgCIVJHADEw4k3i+NJgtImtFPN7/AoW
         yIQ2iHv2xvLEzHS508zLrqZz/vFIvTppdKjBqmpaDYu4LQ9wt72dAcUen2/fQnEfjXXm
         12fP2cWMXgL+J3zFCofoIqXCYMI8abtq1X523BmueDEf4wHeM+0IrStOPYFVEIFCm/Jc
         c0Qh3EciZFuACq1YuVDOGzE9TRzlJpOeLuiCp9ormdjzbysUPdnYQwIH1TWUNs/9tJR/
         brhawHL2BxT8kW4XOJXMg/gDKI5Dd6zkadMQvLGk8GrYRP6H9k63grgMC8eVIauQxW1n
         NWyw==
X-Forwarded-Encrypted: i=1; AL+hErE8eaf2YfRe/XHwUJNh2QuBIJCuGunDLVkT2uY6/PFr/oANkC3KuGelxDGHI2l9XYeoTe1pQRGxlQCPeT7y@lists.infradead.org
X-Gm-Message-State: AB4q+uGD942tjcSSp5jwQs8OjIddSVNlzh/RPRVNDWVnVivOtnqg5bRN
	prNpQmQBPkwZ/gFulRDPXWdaxxqz89ttKbJzkpV2LfeS7Wkg01pE4L/7I0Kw/mJtbwHAL2ErQ0X
	RpKALn7joNNci5cjIL8PgHxo2ars30QE6BpvIX5Cw9A==
X-Gm-Gg: AZFdTZf/vpdT4EqFLVUE5DSuX26xdwY6gCf8WNrdNULLWEJLYGlqXFbO7Y0SXmGgElx
	Nt4ksvt6TdimkIEguBzrJDObKtfwiMqBcNpsmDkpcIdMQEQhnMiPwEW5WwBL0G2O6EPvs7qgMdD
	yEfZW0DAGlDcro923OBPLViNqcY4INxaQiyukSSIZGd7pJ2i6QZHnYTU4oAxMeWWB25NcXUjSO2
	3zKtayspvHn1w344W+EPcJKH/4I8HH4IvCyLQG19oZZ270rgH7KgormR6EOTqnu7W5DJOmWSf1f
	16odqX4ZTeikfprh1juFHrzXhQwb7ElG5qgZfP8STmMZVcW9axnozP0Uz4fmkjhfcI2UMOHrpVD
	WzEv/EYiURx9vyxfwHdt1IF90uVDst4oazlopW4wecx4zv1iawZVixSB7xB68DPnHvbvWby68Hs
	XrcmSXRnaNdnbflMY=
X-Received: by 2002:a17:907:1ca6:b0:c55:48e6:d65e with SMTP id
 a640c23a62f3a-c55d11832d2mr117359066b.34.1796980222192; Fri, 11 Dec 2026
 01:10:22 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261210-rk-dwmac-shutdown-v2-1-712cef3a9764@flipper.net> <3261c7ae-9fd0-47ad-98f7-0acfd77f17ff@bootlin.com>
In-Reply-To: <3261c7ae-9fd0-47ad-98f7-0acfd77f17ff@bootlin.com>
From: Alexey Charkov <alchark@flipper.net>
Date: Fri, 11 Dec 2026 13:10:14 +0400
X-Gm-Features: Aa3M54rvlOczYqxT9M0pokKvRL9DK_2gin0uIv-Gh1W5u17n_U9v6LQKilQPzkE
Message-ID: <CAKTNdwEZMaXtS+qdG7Z=XqERJvVWcaKaCX+inXMZ2gb2TfCNwQ@mail.gmail.com>
Subject: Re: [PATCH net v2] net: stmmac: Stop the DMA on shutdown of platform devices
To: Maxime Chevallier <maxime.chevallier@bootlin.com>
Cc: Heiko Stuebner <heiko@sntech.de>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Maxime Coquelin <mcoquelin.stm32@gmail.com>, Alexandre Torgue <alexandre.torgue@foss.st.com>, 
	Roger Chen <roger.chen@rock-chips.com>, Frank Li <Frank.Li@nxp.com>, 
	Sascha Hauer <s.hauer@pengutronix.de>, Pengutronix Kernel Team <kernel@pengutronix.de>, 
	Fabio Estevam <festevam@gmail.com>, Keguang Zhang <keguang.zhang@gmail.com>, 
	Neil Armstrong <neil.armstrong@linaro.org>, Kevin Hilman <khilman@baylibre.com>, 
	Jerome Brunet <jbrunet@baylibre.com>, 
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
	Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>, 
	Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>, 
	Romain Gantois <romain.gantois@bootlin.com>, Jan Petrous <jan.petrous@oss.nxp.com>, s32@nxp.com, 
	Chen Wang <chen.wang@linux.dev>, Inochi Amaoto <inochiama@gmail.com>, Yixun Lan <dlan@kernel.org>, 
	Troy Mitchell <troy.mitchell@linux.spacemit.com>, Emil Renner Berthing <kernel@esmil.dk>, 
	Minda Chen <minda.chen@starfivetech.com>, Chen-Yu Tsai <wens@kernel.org>, 
	Jernej Skrabec <jernej.skrabec@gmail.com>, Samuel Holland <samuel@sholland.org>, 
	Thierry Reding <thierry.reding@kernel.org>, Jonathan Hunter <jonathanh@nvidia.com>, 
	Drew Fustini <fustini@kernel.org>, Guo Ren <guoren@kernel.org>, Fu Wei <wefu@redhat.com>, 
	Jia Wang <wangjia@ultrarisc.com>, 
	Nobuhiro Iwamatsu <nobuhiro.iwamatsu.x90@mail.toshiba>, 
	Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
	Giuseppe Cavallaro <peppe.cavallaro@st.com>, linux-arm-kernel@lists.infradead.org, 
	linux-rockchip@lists.infradead.org, netdev@vger.kernel.org, 
	linux-stm32@st-md-mailman.stormreply.com, imx@lists.linux.dev, 
	linux-mips@vger.kernel.org, linux-amlogic@lists.infradead.org, 
	linux-arm-msm@vger.kernel.org, linux-renesas-soc@vger.kernel.org, 
	sophgo@lists.linux.dev, linux-riscv@lists.infradead.org, 
	spacemit@lists.linux.dev, linux-sunxi@lists.linux.dev, 
	linux-tegra@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-mediatek@lists.infradead.org, stable@vger.kernel.org
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_011024_719111_4DA7291F 
X-CRM114-Status: GOOD (  24.14  )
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
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "linux-amlogic" <linux-amlogic-bounces@lists.infradead.org>
X-Spam-Status: No, score=-9.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGkgTWF4aW1lLAoKT24gRnJpLCBEZWMgMTEsIDIwMjYgYXQgMTI6NDnigK9QTSBNYXhpbWUgQ2hl
dmFsbGllcgo8bWF4aW1lLmNoZXZhbGxpZXJAYm9vdGxpbi5jb20+IHdyb3RlOgo+Cj4gSGkgQWxl
eGV5LAo+Cj4gT24gMTIvMTAvMjYgMDk6NDIsIEFsZXhleSBDaGFya292IHdyb3RlOgo+ID4gQ2xv
c2UgYSBydW5uaW5nIGludGVyZmFjZSBvbiBzaHV0ZG93biwgc28gdGhhdCB0aGUgRE1BIHN0b3Bz
IGJlZm9yZQo+ID4ga2V4ZWMgaGFuZHMgaXRzIG1lbW9yeSB0byB0aGUgbmV4dCBrZXJuZWwuIERv
IGl0IGluIGEgaGVscGVyIHNoYXJlZCBieQo+ID4gdGhlIHBsYXRmb3JtIGdsdWUgZHJpdmVycywg
YXMgbm9uZSBvZiB0aGVtIGJ1dCBkd21hYy1zdW44aSBoYXMgYQo+ID4gLnNodXRkb3duIGNhbGxi
YWNrIGFuZCBub3RoaW5nIGVsc2Ugb24gdGhlIHBsYXRmb3JtIGJ1cyBzdG9wcyB0aGUKPiA+IGNv
bnRyb2xsZXI6IHJlY2VpdmVkIGZyYW1lcyBvdGhlcndpc2Uga2VlcCBsYW5kaW5nIGluIGJ1ZmZl
cnMgdGhlIG9sZAo+ID4ga2VybmVsIGhhZCBwb3N0ZWQsIHVudGlsIHRoZSBuZXh0IGtlcm5lbCBw
cm9iZXMgdGhlIGRldmljZSBhbmQgcmVzZXRzCj4gPiBpdC4gTGVhdmUgdGhlIFBDSSBnbHVlIGRy
aXZlcnMgYWxvbmUsIGFzIHRoZSBQQ0kgY29yZSBjbGVhcnMgYnVzCj4gPiBtYXN0ZXJpbmcgYWhl
YWQgb2Yga2V4ZWMuCj4gPgo+ID4gRG9uJ3QgcmVseSBvbiB1c2Vyc3BhY2UgdGFraW5nIHRoZSBp
bnRlcmZhY2UgZG93biBmaXJzdCwgYXMga2V4ZWMtdG9vbHMKPiA+IGRvZXMgYnkgZGVmYXVsdCBi
dXQgbm90IHdpdGggLS1uby1pZmRvd24sIG5vciBhbiBpbml0cmFtZnMgbG9hZGVyIHRoYXQKPiA+
IGlzc3VlcyB0aGUga2V4ZWMgc3lzY2FsbHMgaXRzZWxmOiBvbiBhbiBSSzM1NzYgYm9hcmQgd2l0
aCB0aGUgbGluayB1cAo+ID4gYW5kIExBTiB0cmFmZmljIGZsb3dpbmcsIHRoZSBuZXh0IGtlcm5l
bCB0aGVuIGZhaWxzIHRvIHVucGFjayBpdHMKPiA+IGluaXRyYW1mcyAoIlpTVEQtY29tcHJlc3Nl
ZCBkYXRhIGlzIGNvcnJ1cHQiKSBvciBvb3BzZXMgbGF0ZXIsIHdpdGgKPiA+IGZyYW1lcyBzZW50
IGFmdGVyIHRoZSBoYW5kb3ZlciBmb3VuZCBpbiBpdHMgbWVtb3J5Lgo+ID4KPiA+IExlYXZlIGFu
IGludGVyZmFjZSBhcm1lZCBmb3IgV2FrZS1vbi1MQU4gYWxvbmUgb24gcG93ZXItb2ZmLCBhcyBj
bG9zaW5nCj4gPiBpdCBkZXRhY2hlcyB0aGUgUEhZIGFuZCBhc3NlcnRzIGl0cyByZXNldCwgd2hp
bGUgYSBydW5uaW5nIERNQSBpcwo+ID4gaGFybWxlc3Mgb25jZSB0aGUgcG93ZXIgaXMgY3V0Lgo+
ID4KPiA+IEhvb2sgdGhlIGhlbHBlciB1cCBpbiBldmVyeSBwbGF0Zm9ybSBnbHVlIGRyaXZlciwg
YW5kIGNhbGwgaXQgZnJvbSB0aGUKPiA+IGR3bWFjLXN1bjhpIHNodXRkb3duIGNhbGxiYWNrIGFo
ZWFkIG9mIHRoZSBQSFkgcG93ZXItZG93biB0aGVyZSwgd2hpY2gKPiA+IGxlYXZlcyB0aGUgRE1B
IHJ1bm5pbmcuCj4gPgo+ID4gQ2M6IHN0YWJsZUB2Z2VyLmtlcm5lbC5vcmcKPiA+IEZpeGVzOiA0
N2RkN2E1NDBiOGEgKCJuZXQ6IGFkZCBzdXBwb3J0IGZvciBTVE1pY3JvZWxlY3Ryb25pY3MgRXRo
ZXJuZXQgY29udHJvbGxlcnMuIikKPiA+IFN1Z2dlc3RlZC1ieTogTWF4aW1lIENoZXZhbGxpZXIg
PG1heGltZS5jaGV2YWxsaWVyQGJvb3RsaW4uY29tPgo+ID4gU2lnbmVkLW9mZi1ieTogQWxleGV5
IENoYXJrb3YgPGFsY2hhcmtAZmxpcHBlci5uZXQ+Cj4KPiBUaGF0J3MgYmV0dGVyLCB0aGFua3Mu
Cj4KPiBIb3dldmVyIEkgdGhpbmsgd2Ugc2hvdWxkIHNwbGl0IHRoYXQgOgo+Cj4gIC0gU2VuZCB0
byAtbmV0IHRoZSBuZXcgaGVscGVyICsgcm9ja2NoaXAgdXNpbmcgaXQsIGFzIGl0J3MgdGhlIG9u
ZQo+ICAgIHlvdSd2ZSB0ZXN0ZWQgb24uCj4KPiAgLSBBbGwgdGhlIG90aGVyIGdsdWUgY29udmVy
c2lvbnMgc2hvdWxkIGdvIHRvIG5ldC1uZXh0IGluIGEgc2VwYXJhdGUKPiAgICBwYXRjaCAob25j
ZSB0aGlzIG9uZSBpcyBtZXJnZWQgaW4gbmV0LCB0aGVuIG5ldCBtZXJnZWQgaW50byBuZXQtbmV4
dCkuCj4KPiAgICBXZSBjYW4ndCB0ZXN0IG9uIGFsbCB0aGVzZSBhbmQgaGF2aW5nIGFsbCBvZiB0
aGF0IGluIG9uZQo+ICAgIHBhdGNoIHdpbGwgbWFrZSBhIHBvdGVudGlhbCByZXZlcnQgYnJlYWsg
UksgYWdhaW4uCgpTb3VuZHMgZ29vZCwgd2lsbCBkby4gVGhlcmUgYXJlIGFsc28gc29tZSB2YWxp
ZCBzdWdnZXN0aW9ucyBmcm9tClNhc2hpa28sIHNvIEknbGwgcmVzZW5kIHYzIGZvciAtbmV0IHdp
dGggdGhvc2UgZm9sZGVkIGluLCBhbmQgdGhlbgpmb2xsb3cgdXAgd2l0aCBub24tUksgcGxhdGZv
cm1zIHNlcGFyYXRlbHkuCgpCZXN0IHJlZ2FyZHMsCkFsZXhleQoKX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX18KbGludXgtYW1sb2dpYyBtYWlsaW5nIGxpc3QK
bGludXgtYW1sb2dpY0BsaXN0cy5pbmZyYWRlYWQub3JnCmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQu
b3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtYW1sb2dpYwo=
