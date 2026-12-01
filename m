Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 995AA606A68E
	for <linux-amlogic@archiver.kernel.org>; Tue,  1 Dec 2026 16:19:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=CtUOUScO;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=thegoodpenguin-co-uk.20260707.gappssmtp.com header.i=@thegoodpenguin-co-uk.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=pIHTQvKo
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ApxbLPoapYPOF+yyemmm5MynNGKhN8d8qt7aFifWCjM=; b=CtUOUScOsy/a7yW5s39Ahl/38C
	xyVbvvmvMae0FE8n0shAJQ+tw+4LXndXh3oeA9gkcs6KzynzPpn7MgY4QZYnBjBAGtgeH+IRrUbjG
	5K9klciLVAaqy5RtX4XQpltlxo0vLSnYIX+L1l6+HI14AjqzxlIYWJgxtFWC8iXUQS0fcw4mMlier
	9G5sDkP+vNt9KgMJaOyRw6ZRDXZ43vVTxfKKdngEFQ8TY3ll9gIeVttu/KtA4FHQoreAp9nTdnKPU
	0E4qBG7SvSdcfY9llROHsT78KWqk3fr744efIV8XoCHtnWZfLctHe3phd8XPXIRSeYYH8H0FbgpMz
	z7MAZsdA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYQZx-00000008h2J-3Vnj;
	Tue, 01 Dec 2026 16:19:41 +0000
Received: from mail-wm1-x32a.google.com ([2a00:1450:4864:20::32a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYQZh-00000008gWe-2r9H
	for linux-amlogic@lists.infradead.org;
	Tue, 01 Dec 2026 16:19:30 +0000
Received: by mail-wm1-x32a.google.com with SMTP id 5b1f17b1804b1-4bb6886d30aso114696055e9.3
        for <linux-amlogic@lists.infradead.org>; Tue, 01 Dec 2026 08:19:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=thegoodpenguin-co-uk.20260707.gappssmtp.com; s=20260707; t=1796141964; x=1796746764; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4UqyECq+T9LBl/2FWiejHW4t62qAzL8wymJTznxKxtM=;
        b=pIHTQvKojvgxW8gAJ9kQ92AbuEP6XPATfUXhzVHpZSdv1IhEFf1HlNj7Th89+anAgV
         xhEzyx4TPme7mfqFfgxwUUgPnjKOJIv7D0SyOCtXiyO7fC4tynEpJBSqKwgHLaNFMKr+
         CRTn245iU7xMtg6deEm/Vn6/KnuyvjNsUX8YOv8YdU7cHDCB+/wZRk4CxJjpm6ipcR3R
         dpe6/GuOtqbey0Y0hLAkv/7iE/ui9ql0oWbxJqF3jtxZFvqPd+SF1SXEKyfi1Uz9xJNR
         sG4W38ZYIaJuvogr0kB5v2wXkPnQTyhmCdsCftVo5f36QH/no4+tpGW4JFXoGhinIADv
         oIwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796141964; x=1796746764;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4UqyECq+T9LBl/2FWiejHW4t62qAzL8wymJTznxKxtM=;
        b=HzZz4MnM+QoEDRFmI2BLP0X6rWA1OuucEGPjrQOcC2Q114InORhyyjDmI1aclbCEYx
         rFENAJhtYl4kl1OlZtp+xnFj2+9OLuys2tGhRYAritzCrq4ARSqhsqF6B6upcLvdeBMu
         zH586i5bXwOjN6DovQWVKOTtIA6cHmldGLuZHh8FEdaeouS2bVohMg1krmXNji6gW7GI
         OTyvzC/JnVtZNxUzKTiQqyYa744KIizF52doObhSlAPUj/FHi6lG6orG8u0gTSknCLr5
         NWGeH684GIGHVbvjzv+2s/EVrgLJkreLxeucr+gVsNQugEUSS8maibXhxk6xNdIFrDhl
         hvFg==
X-Forwarded-Encrypted: i=1; AL+hErHpI6Y7x3JLtZZOUqiBi04/vSK+GuPZRovb4ULJ9GVpU6lxcPvP4MAWD1QGYb/p93L1mf+vNXW5kR8aFKdf@lists.infradead.org
X-Gm-Message-State: APuU4Z/gHYWqdD8ecaWYdRaO88aL43pHB1QQLe1CZLXGRlDnAHHT/XL3
	kf7pvzPjFvwQc/RHPW2Cp6lBrIE3nCDScSO6dc3ag88N4MOy2RMbdUWhOZW7xl8H/6g=
X-Gm-Gg: AZFdTZcNXsgWt4btHIXXjf4E5iYREM1EXkcJfdlvfadhhWhtEbkHUf5KgOuJqWrZD1S
	kCTKiIdLmTeOB+AYzRJwY96OkvWPvyMFb4see0OR3AMcDl7cH7l8KPS1/PSvVxBteEcd8OmrKcU
	uco2YEFThcSHH/fJrVx31Z0018yIjGbip5MvmXXU8c6riaTYsXRQ7GGIiX4kzLJtJgTvCbneyNx
	UnwrhTqEn4sQn/GA5D8AxwRVzv/YKA+62DevWvBnxPTSQinwXZ+8zbxtWoh74IIx8LeebQsyZk3
	XAwnn5tEITkHhqd1xnyzSppRgQw5Sl3p0Wf2ds76Zm3XweFGMe4rkqGKI4ziWGJsKIXSh5MP93/
	v+sQ9wN4KEoqca2YAuDWElBrQ/OEoZoLUlpuzdR3Wy0Rx9YDnd6uDTCTXNa1YfxgKDfS2wZyIAJ
	8Zee67wjqbY9ujup//Z9pAC2OscrqaQi4VOII1eApcA2lHwUzBIEgqOsB3BAATsFWglpSXVS66Q
	JG2O+dEJveCUVht5oGjjPHZJrDhwV7b9PUBjC5GE0kWcPs2JAYoqjoKxtVI5XUka0ynbZQF/a5o
	IVzIG/Y/NvPACqCkXqx6By6fXSUbl7KbBLVWSZkiw89V41bu06fj88YDfNRvybTFsoLmh8fA9b+
	t5RRI
X-Received: by 2002:a05:600c:64c7:b0:4bb:68b9:f610 with SMTP id 5b1f17b1804b1-4bb887ffee2mr716199015e9.9.1796141964006;
        Tue, 01 Dec 2026 08:19:24 -0800 (PST)
Received: from [10.42.0.1] ([2a00:23c7:1d1a:9c01:30e5:6d0:8d5d:1fe7])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884a15absm945231845e9.9.2026.12.01.08.19.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 08:19:23 -0800 (PST)
From: Pawel Zalewski <pzalewski@thegoodpenguin.co.uk>
Date: Tue, 01 Dec 2026 16:18:54 +0000
Subject: [PATCH v2 08/10] mtd: maps: Unify list terminator for of_device_id
 lists
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261201-acpi-mtd-v2-8-e3323514e85b@thegoodpenguin.co.uk>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796141937; l=2078;
 i=pzalewski@thegoodpenguin.co.uk; s=20260430; h=from:subject:message-id;
 bh=S4PruIDgOCDO87SqFCkzO+DoK6KLGMDPT5AWOnOfdqc=;
 b=YXk4wEAU4TKN44xsQi4oWfKttOSO/SHiC54lStPgCJ5Y19ZL/aRgwDFirC+X8O7rNsfWwOa78
 1JVs/J0IqHtAnjSezCsU2TOuP/ANuKgy503/wQvVnuuy2zE1a49IJEo
X-Developer-Key: i=pzalewski@thegoodpenguin.co.uk; a=ed25519;
 pk=vHq4n9IonORH2GTzLv8r6CWAFHzgfBuNkQPXA8NSly0=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_081925_816256_1D17EF7B 
X-CRM114-Status: GOOD (  16.59  )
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

VW5pZnkgdGhlIGxpc3QgdGVybWluYXRvciB0byBoYXZlIGEgc2luZ2xlIHNwYWNlIGJldHdlZW4g
dGhlIGJyYWNrZXRzIGFuZApubyB0cmFpbGluZyBjb21tYS4gVGhpcyBjaGFuZ2UgZG9lc24ndCBp
bnRyb2R1Y2UgYW55IGRpZmZzIGJldHdlZW4KcHJlL3Bvc3QgdG8gdGhlIGNvbXBpbGVkIGJpbmFy
aWVzIG9mIHRoZSBtb2RpZmllZCBkcml2ZXJzIGFuZCBqdXN0IGFsaWducwp0aGVzZSB0byB0aGUg
Y29tbW9uIHN0eWxlIHdpdGggb3RoZXIgKl9kZXZpY2VfaWQgYXJyYXlzLgoKU2lnbmVkLW9mZi1i
eTogUGF3ZWwgWmFsZXdza2kgPHB6YWxld3NraUB0aGVnb29kcGVuZ3Vpbi5jby51az4KQWNrZWQt
Ynk6IFV3ZSBLbGVpbmUtS8O2bmlnIDx1LmtsZWluZS1rb2VuaWdAYmF5bGlicmUuY29tPgotLS0K
IGRyaXZlcnMvbXRkL21hcHMvbGFudGlxLWZsYXNoLmMgICAgICB8IDIgKy0KIGRyaXZlcnMvbXRk
L21hcHMvcGh5c21hcC12ZXJzYXRpbGUuYyB8IDQgKystLQogZHJpdmVycy9tdGQvbWFwcy9zdW5f
dWZsYXNoLmMgICAgICAgIHwgMiArLQogMyBmaWxlcyBjaGFuZ2VkLCA0IGluc2VydGlvbnMoKyks
IDQgZGVsZXRpb25zKC0pCgpkaWZmIC0tZ2l0IGEvZHJpdmVycy9tdGQvbWFwcy9sYW50aXEtZmxh
c2guYyBiL2RyaXZlcnMvbXRkL21hcHMvbGFudGlxLWZsYXNoLmMKaW5kZXggNTE5MTI2YWJiOWE1
Li4xZWUxNWQ1MGJkN2YgMTAwNjQ0Ci0tLSBhL2RyaXZlcnMvbXRkL21hcHMvbGFudGlxLWZsYXNo
LmMKKysrIGIvZHJpdmVycy9tdGQvbWFwcy9sYW50aXEtZmxhc2guYwpAQCAtMTc3LDcgKzE3Nyw3
IEBAIHN0YXRpYyB2b2lkIGx0cV9tdGRfcmVtb3ZlKHN0cnVjdCBwbGF0Zm9ybV9kZXZpY2UgKnBk
ZXYpCiAKIHN0YXRpYyBjb25zdCBzdHJ1Y3Qgb2ZfZGV2aWNlX2lkIGx0cV9tdGRfbWF0Y2hbXSA9
IHsKIAl7IC5jb21wYXRpYmxlID0gImxhbnRpcSxub3IiIH0sCi0Je30sCisJeyB9CiB9OwogTU9E
VUxFX0RFVklDRV9UQUJMRShvZiwgbHRxX210ZF9tYXRjaCk7CiAKZGlmZiAtLWdpdCBhL2RyaXZl
cnMvbXRkL21hcHMvcGh5c21hcC12ZXJzYXRpbGUuYyBiL2RyaXZlcnMvbXRkL21hcHMvcGh5c21h
cC12ZXJzYXRpbGUuYwppbmRleCAyZTc3OTExMWJmNzkuLjlkMzA4YzRmMjFlNSAxMDA2NDQKLS0t
IGEvZHJpdmVycy9tdGQvbWFwcy9waHlzbWFwLXZlcnNhdGlsZS5jCisrKyBiL2RyaXZlcnMvbXRk
L21hcHMvcGh5c21hcC12ZXJzYXRpbGUuYwpAQCAtNTgsNyArNTgsNyBAQCBzdGF0aWMgY29uc3Qg
c3RydWN0IG9mX2RldmljZV9pZCBzeXNjb25fbWF0Y2hbXSA9IHsKIAkJLmNvbXBhdGlibGUgPSAi
YXJtLHJlYWx2aWV3LXBieC1zeXNjb24iLAogCQkuZGF0YSA9ICh2b2lkICopUkVBTFZJRVdfRkxB
U0hQUk9ULAogCX0sCi0Je30sCisJeyB9CiB9OwogCiAvKgpAQCAtNzcsNyArNzcsNyBAQCBzdGF0
aWMgY29uc3Qgc3RydWN0IG9mX2RldmljZV9pZCBzeXNjb25fbWF0Y2hbXSA9IHsKIAogc3RhdGlj
IGNvbnN0IHN0cnVjdCBvZl9kZXZpY2VfaWQgZWJpX21hdGNoW10gPSB7CiAJeyAuY29tcGF0aWJs
ZSA9ICJhcm0sZXh0ZXJuYWwtYnVzLWludGVyZmFjZSJ9LAotCXsgfSwKKwl7IH0KIH07CiAKIHN0
YXRpYyBpbnQgYXBfZmxhc2hfaW5pdChzdHJ1Y3QgcGxhdGZvcm1fZGV2aWNlICpwZGV2KQpkaWZm
IC0tZ2l0IGEvZHJpdmVycy9tdGQvbWFwcy9zdW5fdWZsYXNoLmMgYi9kcml2ZXJzL210ZC9tYXBz
L3N1bl91Zmxhc2guYwppbmRleCBjYWM3ODBjZDIzZjkuLjI5NjBjZWJkYjBkZCAxMDA2NDQKLS0t
IGEvZHJpdmVycy9tdGQvbWFwcy9zdW5fdWZsYXNoLmMKKysrIGIvZHJpdmVycy9tdGQvbWFwcy9z
dW5fdWZsYXNoLmMKQEAgLTEzOCw3ICsxMzgsNyBAQCBzdGF0aWMgY29uc3Qgc3RydWN0IG9mX2Rl
dmljZV9pZCB1Zmxhc2hfbWF0Y2hbXSA9IHsKIAl7CiAJCS5uYW1lID0gVUZMQVNIX09CUE5BTUUs
CiAJfSwKLQl7fSwKKwl7IH0KIH07CiAKIE1PRFVMRV9ERVZJQ0VfVEFCTEUob2YsIHVmbGFzaF9t
YXRjaCk7CgotLSAKMi41My4wCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX18KbGludXgtYW1sb2dpYyBtYWlsaW5nIGxpc3QKbGludXgtYW1sb2dpY0BsaXN0
cy5pbmZyYWRlYWQub3JnCmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGlu
Zm8vbGludXgtYW1sb2dpYwo=
