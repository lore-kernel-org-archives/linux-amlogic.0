Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3AE35606A685
	for <linux-amlogic@archiver.kernel.org>; Tue,  1 Dec 2026 16:19:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=IVBMZW1L;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=thegoodpenguin-co-uk.20260707.gappssmtp.com header.i=@thegoodpenguin-co-uk.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=I3Usg2ie
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=BELCZUUJ7r6NiRd22Pq6/RvRCQ9dY0ugzuMoKHX4dAg=; b=IVBMZW1L3y2oNaMPzIyRF5SVIl
	5fVYqWc+rsXMNS/wqshMceO7fOmEFdBQXHwBUSNDKeD78QUbpcV3b3rTPkUwKBMYStOQX2Fe0yw3Z
	pV6uqyHTP9Uj+ZNIYhFjKqeZvt7spv0jct9eRMMjAY2dzdAtQhNSrSKhUmncYqlMCbHACfgh6kBTY
	o3O08slGwvzla6/mClZ007gipCIGhkEfwCOdqWigrzrQfcLGxREqVQuhvR5PSqspUZ0wOctzDu3Sw
	G6VxGZoYS3fqkoh90Wpv+YqTCvg+fUocN0dxA2TW61VHwjIxDeyzkMTl0bNR8D7+ckiDxZ6OCJ2L8
	EkPnW0gg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYQZf-00000008gUr-3Rdt;
	Tue, 01 Dec 2026 16:19:23 +0000
Received: from mail-wm1-x332.google.com ([2a00:1450:4864:20::332])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYQZT-00000008gCN-2oFd
	for linux-amlogic@lists.infradead.org;
	Tue, 01 Dec 2026 16:19:14 +0000
Received: by mail-wm1-x332.google.com with SMTP id 5b1f17b1804b1-4bb70074ab2so126413665e9.0
        for <linux-amlogic@lists.infradead.org>; Tue, 01 Dec 2026 08:19:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=thegoodpenguin-co-uk.20260707.gappssmtp.com; s=20260707; t=1796141949; x=1796746749; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Eu8v+ZgKDAnpWLTvwg0IoTLaXT4N9mA2rEURKvqtVPc=;
        b=I3Usg2iejOyH+z0RZ0Y4vXGjre5qG0C9aAJ9utzz+2tjD6sLSVYRFG4zn67puf1tpT
         4WIYht2e+NIEG5A6hnca9JKwDftZ+w+T9gu9FIoa9DRr7fMUULhTzIFcAiTFiKNAv0hI
         V6jDW9OPtHtnQV78V5WY9nhmVjxiJQdxgEBHsEjOP631l38Auyf2dQy4/WTlcJjSSZIy
         L6ehxSTZYrMJrD9pkSBByEIMg45babSjRC/X3ALLC53wNpbBYn3roSS5kvCpPShoxe8r
         RbX2tlDd9Pmdoso3n7ySazPgR8KfJPULiYm0OnWyGrUqLzFbfEm6I7Ozs4vofBVkW81M
         4KmA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796141949; x=1796746749;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Eu8v+ZgKDAnpWLTvwg0IoTLaXT4N9mA2rEURKvqtVPc=;
        b=ZmXOuIVygMupKGZvn87LR3eIMT9luRxMJdrS4YIpLEd2HA5eXPqb9qG1KAaXJ2D63V
         dwUGKUKOD4iqOR0dF1Pn79QcngKpmNkg0EoXZ/+pscSVLF4GHaFKv8a4HbZNH/TTybwH
         AkpsMbKzR1TE84brxMS1DHQMg+QGWZRsaRAlQZEKaPu/McLF+40DFE/swWSNOuCeOM7y
         eeyorkUORwusoasSEXMA09K0WoKjI3Memdg61OtCb1D7qRpBefK1YTWUGco1oTdq8Hwp
         YszTiSv1lf2ARkfOXzdtH6PNzaNs057juVvr3SAYFfu45o2zJOfLldvax06QOLZbJ6Yq
         EKUA==
X-Forwarded-Encrypted: i=1; AL+hErG0DMphI64AcRrilXLfhJGdc9KeYM0nD2W7z8gjhm0arf+pUj4PIhQ2HA3UtvwSguElhvOpK5hArfu/31/b@lists.infradead.org
X-Gm-Message-State: APuU4Z/2x4HN+9C5DNhwNaDltzgk+Wwk7nyhWUd303Z48B2L+zzaAsgY
	6IJzwxAB2zpUa1MheeBHs0AEqNLSiwjv++crwHEF3eMZHJKr8b48vLwxyaQcnH0WP2w=
X-Gm-Gg: AZFdTZfvyhy8fDRE3GdkWDdV9o4+mX+L4abFjViMAdnsaY977a54GbBPit6Q1pF0rdB
	Nr074EdaJdLMzyALd/spJi53XR0XileIsCz5JEhEtKf6rX3ReQj00+0bc/Z/JieIdRVwxaV72vz
	/AywyPPU+u/vqfB6zuo8/W1MR4g8sI76PhanAcK06S8sXQ7LmFD/G98qoraTkhAfFCbSeRY01nc
	JP1t/JNGTDSuZh9PQAx+gbm0vaVy7hN4G2MmzfRW0Qra1fMt/KdFv4euO0L++K9O+yp7CPAhEJJ
	4FjL+ibMl41KhuY+ledmDeAF7zpnfqUUzi30PK8v03A5bw2WJKlGRVcPGVLWdezfd7DlNuT8TLX
	s5GOYxDSsgXvwZ68z2f2ccQJ9LNpjVAyxM71Di2L1Muwte70ubQr3isfAKf5tSJQdKBxftlaYRT
	cRriJg0CqcMG2Wn5yC4TJ1xMvVB84i9X6R7QX4sRmQ9C0R1178BjarovWCc9Nl42GtzoPKYZOQT
	0DC7HvCLHIFFiS2eXruW20kPfTzgMOaQOnu3vMb0RfGEle6e+X2ctuDeQqHKLCq0JmFpvxWvgmc
	eLaQFQ96gjcDjAVOiyO6DGMQB4OmgTZg3OOnKSzGzk2TKr9/vQakBpvI/HNQdct7V9uS7ezybiL
	CaO4lMNghcSBtugyRdAMgPZj1BA==
X-Received: by 2002:a05:600c:e549:10b0:4bb:a60a:fc8 with SMTP id 5b1f17b1804b1-4bba60a11d2mr277150995e9.35.1796141949614;
        Tue, 01 Dec 2026 08:19:09 -0800 (PST)
Received: from [10.42.0.1] ([2a00:23c7:1d1a:9c01:30e5:6d0:8d5d:1fe7])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884a15absm945231845e9.9.2026.12.01.08.19.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 08:19:09 -0800 (PST)
From: Pawel Zalewski <pzalewski@thegoodpenguin.co.uk>
Date: Tue, 01 Dec 2026 16:18:49 +0000
Subject: [PATCH v2 03/10] mtd: maps: int0800: Use named initializers for
 acpi_device_id
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261201-acpi-mtd-v2-3-e3323514e85b@thegoodpenguin.co.uk>
References: <20261201-acpi-mtd-v2-0-e3323514e85b@thegoodpenguin.co.uk>
In-Reply-To: <20261201-acpi-mtd-v2-0-e3323514e85b@thegoodpenguin.co.uk>
To: Miquel Raynal <miquel.raynal@bootlin.com>, 
 Richard Weinberger <richard@nod.at>, Vignesh Raghavendra <vigneshr@ti.com>, 
 Pratyush Yadav <pratyush@kernel.org>, Michael Walle <mwalle@kernel.org>, 
 Takahiro Kuwano <takahiro.kuwano@infineon.com>, 
 Vladimir Zapolskiy <vz@mleia.com>, Robert Jarzmik <robert.jarzmik@free.fr>, 
 Alexander Usyskin <alexander.usyskin@intel.com>, 
 Joern Engel <joern@lazybastard.org>, 
 Madhavan Srinivasan <maddy@linux.ibm.com>, 
 Michael Ellerman <mpe@ellerman.id.au>, Nicholas Piggin <npiggin@gmail.com>, 
 "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>, 
 "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>, 
 Shrikanth Hegde <sshegde@linux.ibm.com>, 
 Michal Simek <michal.simek@amd.com>, 
 Nicolas Ferre <nicolas.ferre@microchip.com>, 
 Alexandre Belloni <alexandre.belloni@bootlin.com>, 
 Claudiu Beznea <claudiu.beznea@tuxon.dev>, 
 Brian Norris <computersforpeace@gmail.com>, 
 Kamal Dasu <kamal.dasu@broadcom.com>, 
 Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, 
 William Zhang <william.zhang@broadcom.com>, 
 Anand Gore <anand.gore@broadcom.com>, 
 Kursad Oney <kursad.oney@broadcom.com>, 
 Florian Fainelli <florian.fainelli@broadcom.com>, 
 =?utf-8?q?Rafa=C5=82_Mi=C5=82ecki?= <rafal@milecki.pl>, 
 Ray Jui <rjui@broadcom.com>, Scott Branden <sbranden@broadcom.com>, 
 Han Xu <han.xu@nxp.com>, Paul Cercueil <paul@crapouillou.net>, 
 Harvey Hunt <harveyhuntnexus@gmail.com>, 
 Keguang Zhang <keguang.zhang@gmail.com>, 
 Piotr Wojtaszczyk <piotr.wojtaszczyk@timesys.com>, 
 Liang Yang <liang.yang@amlogic.com>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Frank Li <Frank.Li@nxp.com>, Sascha Hauer <s.hauer@pengutronix.de>, 
 Pengutronix Kernel Team <kernel@pengutronix.de>, 
 Fabio Estevam <festevam@gmail.com>, Manivannan Sadhasivam <mani@kernel.org>, 
 Heiko Stuebner <heiko@sntech.de>, 
 Maxime Coquelin <mcoquelin.stm32@gmail.com>, 
 Alexandre Torgue <alexandre.torgue@foss.st.com>, 
 Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>, Stefan Agner <stefan@agner.ch>, 
 Lucas Stach <dev@lynxeye.de>, Thierry Reding <thierry.reding@kernel.org>, 
 Jonathan Hunter <jonathanh@nvidia.com>, Jacky Huang <ychuang3@nuvoton.com>, 
 Shan-Chun Hung <schung@nuvoton.com>, 
 Tudor Ambarus <tudor.ambarus@linaro.org>, Linus Walleij <linusw@kernel.org>, 
 Kyungmin Park <kyungmin.park@samsung.com>
Cc: linux-mtd@lists.infradead.org, linux-arm-kernel@lists.infradead.org, 
 linuxppc-dev@lists.ozlabs.org, imx@lists.linux.dev, 
 linux-mips@vger.kernel.org, linux-amlogic@lists.infradead.org, 
 linux-kernel@vger.kernel.org, linux-mediatek@lists.infradead.org, 
 linux-arm-msm@vger.kernel.org, linux-rockchip@lists.infradead.org, 
 linux-stm32@st-md-mailman.stormreply.com, linux-sunxi@lists.linux.dev, 
 linux-tegra@vger.kernel.org, 
 Pawel Zalewski <pzalewski@thegoodpenguin.co.uk>, 
 =?utf-8?q?Uwe_Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796141937; l=893;
 i=pzalewski@thegoodpenguin.co.uk; s=20260430; h=from:subject:message-id;
 bh=SnrFT6fD2Xg3tKM06mppQmWbU2PiGfhEY9tVgnX0H0k=;
 b=0ECBswAzyVv4//1wthOwX0bD38qhIrqyhCP+l74QoX8DG94eUI+2jMwJ6Ysm7e8I9wK7XsmoM
 0OTLV82oGqaAcU0eQUuV+Q1UEs717IqATkONvAs1YH+qRzWnmb4F4p8
X-Developer-Key: i=pzalewski@thegoodpenguin.co.uk; a=ed25519;
 pk=vHq4n9IonORH2GTzLv8r6CWAFHzgfBuNkQPXA8NSly0=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_081911_872839_EFBFE495 
X-CRM114-Status: GOOD (  15.28  )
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VXNlIGEgZGVzaWduYXRlZCBpbml0aWFsaXplciBmb3IgdGhlIGFjcGlfZGV2aWNlX2lkIGZpZWxk
cyB3aGljaCBtYWtlcyB0aGUKY29kZSBtb3JlIHJlYWRhYmxlIGFuZCBjb25zaXN0ZW50IHdpdGgg
aG93IGxpc3RzIGFyZSBpbml0aWFsaXplZCBpbiB0aGUKcmVzdCBvZiB0aGUga2VybmVsIGNvZGUg
YmFzZS4gQWxzbyBkcm9wIGV4cGxpY2l0bHkgc2V0dGluZyBmaWVsZHMgdG8gMAp3aGVyZSBpdCBp
cyByZWR1bmRhbnQuCgpTaWduZWQtb2ZmLWJ5OiBQYXdlbCBaYWxld3NraSA8cHphbGV3c2tpQHRo
ZWdvb2RwZW5ndWluLmNvLnVrPgpBY2tlZC1ieTogVXdlIEtsZWluZS1Lw7ZuaWcgPHUua2xlaW5l
LWtvZW5pZ0BiYXlsaWJyZS5jb20+Ci0tLQogZHJpdmVycy9tdGQvbWFwcy9pbnQwODAwLmMgfCAy
ICstCiAxIGZpbGUgY2hhbmdlZCwgMSBpbnNlcnRpb24oKyksIDEgZGVsZXRpb24oLSkKCmRpZmYg
LS1naXQgYS9kcml2ZXJzL210ZC9tYXBzL2ludDA4MDAuYyBiL2RyaXZlcnMvbXRkL21hcHMvaW50
MDgwMC5jCmluZGV4IDFmNWE3YzQ5MzZkZC4uZmViNzIxOTA4OTg5IDEwMDY0NAotLS0gYS9kcml2
ZXJzL210ZC9tYXBzL2ludDA4MDAuYworKysgYi9kcml2ZXJzL210ZC9tYXBzL2ludDA4MDAuYwpA
QCAtODgsNyArODgsNyBAQCBzdGF0aWMgdm9pZCBpbnQwODAwX3JlbW92ZShzdHJ1Y3QgcGxhdGZv
cm1fZGV2aWNlICpwZGV2KQogfQogCiBzdGF0aWMgY29uc3Qgc3RydWN0IGFjcGlfZGV2aWNlX2lk
IGludDA4MDBfaWRzW10gPSB7Ci0JeyAiSU5UMDgwMCIsIDAgfSwKKwl7IC5pZCA9ICJJTlQwODAw
IiB9LAogCXsgfQogfTsKIE1PRFVMRV9ERVZJQ0VfVEFCTEUoYWNwaSwgaW50MDgwMF9pZHMpOwoK
LS0gCjIuNTMuMAoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fCmxpbnV4LWFtbG9naWMgbWFpbGluZyBsaXN0CmxpbnV4LWFtbG9naWNAbGlzdHMuaW5mcmFk
ZWFkLm9yZwpodHRwOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4
LWFtbG9naWMK
