Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08C9C606A334
	for <linux-amlogic@archiver.kernel.org>; Sat, 19 Dec 2026 22:21:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=VIU+xKPn
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=+NuG7tp/xwGVi+SAAtgPJVJ3gnbLmZaNpHC1NSGuniQ=; b=VIU+xKPnRw1MEqiUkHrDk0eO0A
	z0bsh9v3fVnW7hM/IhWPjm1N+CjbzWDF+qvmjJ6cYd4ChUvQfBX1IknjYVq6nwiQ69QZIwp98l/v5
	wwU+IFenOo0IMrpACoRWjB2SdA3zIG8Us1ZsaL+S4m2Kn83LNVrX6MHIhxGq/GwMaTodqiDqa8ymR
	BcOHcRy0CGJJmhZrlv0loPVEkI9W6quuEDlZ4mAGcX5LI7DIDh5M6DmpTRL0WX87BAj6PGxcpT/Ht
	n8qnaq6KGb6WXKUvlu8CtFnLR+3SZzBfaveEqY48eOLQkoG/a8EsY280lcTY5+4/YSVlqp5iXZ02i
	yRZNDxdg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xf2nM-00000005Mmo-3sxe;
	Sat, 19 Dec 2026 22:20:52 +0000
Received: from linkmauve.fr ([82.65.109.163])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xf2nJ-00000005MlE-2KI2;
	Sat, 19 Dec 2026 22:20:51 +0000
Received: by linkmauve.fr (Postfix, from userid 1000)
	id D67ED72DB7C9; Sat, 19 Dec 2026 23:20:44 +0100 (CET)
From: Link Mauve <linkmauve@linkmauve.fr>
To: Srinivas Kandagatla <srini@kernel.org>
Cc: Link Mauve <linkmauve@linkmauve.fr>,
	Sasha Finkelstein <k@chaosmail.tech>,
	Andy Shevchenko <andriy.shevchenko@intel.com>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Sven Peter <sven@kernel.org>,
	Janne Grunau <j@jannau.net>,
	Neal Gompa <neal@gompa.dev>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Vladimir Zapolskiy <vz@mleia.com>,
	=?UTF-8?q?Andr=C3=A9=20Draszik?= <andre.draszik@linaro.org>,
	Orson Zhai <orsonzhai@gmail.com>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	Chunyan Zhang <zhang.lyra@gmail.com>,
	Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>,
	Kalyani Akula <kalyani.akula@amd.com>,
	Michal Simek <michal.simek@amd.com>,
	Miguel Ojeda <ojeda@kernel.org>,
	Boqun Feng <boqun@kernel.org>,
	Gary Guo <gary@garyguo.net>,
	=?UTF-8?q?Bj=C3=B6rn=20Roy=20Baron?= <bjorn3_gh@protonmail.com>,
	Benno Lossin <lossin@kernel.org>,
	Andreas Hindborg <a.hindborg@kernel.org>,
	Alice Ryhl <aliceryhl@google.com>,
	Trevor Gross <tmgross@umich.edu>,
	Danilo Krummrich <dakr@kernel.org>,
	Daniel Almeida <daniel.almeida@collabora.com>,
	Tamir Duberstein <tamird@kernel.org>,
	Alexandre Courbot <acourbot@nvidia.com>,
	=?UTF-8?q?Onur=20=C3=96zkan?= <work@onurozkan.dev>,
	Johan Hovold <johan@kernel.org>,
	Ronald Claveau <linux-kernel-dev@aliel.fr>,
	Daniel Lezcano <daniel.lezcano@kernel.org>,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	asahi@lists.linux.dev,
	imx@lists.linux.dev,
	linux-arm-msm@vger.kernel.org,
	linux-stm32@st-md-mailman.stormreply.com,
	rust-for-linux@vger.kernel.org
Subject: [PATCH v8 1/3] firmware: meson: pass a const buffer to meson_sm_call_write()
Date: Sat, 19 Dec 2026 23:20:36 +0100
Message-ID: <20261219222040.1846187-2-linkmauve@linkmauve.fr>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261219222040.1846187-1-linkmauve@linkmauve.fr>
References: <20261219222040.1846187-1-linkmauve@linkmauve.fr>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261219_142049_896060_71C80218 
X-CRM114-Status: GOOD (  10.36  )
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
X-Spam-Status: No, score=-18.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhpcyB3YXMgZm91bmQgd2hpbGUgaW50cm9kdWNpbmcgdGhlIG5ldyBudm1lbS1wcm92aWRlciBy
ZWdfd3JpdGVfY29uc3QKY2FsbGJhY2sgaW4gbWVzb25fc21fY2FsbF93cml0ZSgp4oCZcyBvbmx5
IHVzZXIsIGluIG1lc29uLWVmdXNlLgoKU2lnbmVkLW9mZi1ieTogTGluayBNYXV2ZSA8bGlua21h
dXZlQGxpbmttYXV2ZS5mcj4KUmV2aWV3ZWQtYnk6IEFuZHkgU2hldmNoZW5rbyA8YW5kcml5LnNo
ZXZjaGVua29AaW50ZWwuY29tPgotLS0KIGRyaXZlcnMvZmlybXdhcmUvbWVzb24vbWVzb25fc20u
YyAgICAgICB8IDIgKy0KIGRyaXZlcnMvbnZtZW0vbWVzb24tZWZ1c2UuYyAgICAgICAgICAgICB8
IDQgKystLQogaW5jbHVkZS9saW51eC9maXJtd2FyZS9tZXNvbi9tZXNvbl9zbS5oIHwgMiArLQog
MyBmaWxlcyBjaGFuZ2VkLCA0IGluc2VydGlvbnMoKyksIDQgZGVsZXRpb25zKC0pCgpkaWZmIC0t
Z2l0IGEvZHJpdmVycy9maXJtd2FyZS9tZXNvbi9tZXNvbl9zbS5jIGIvZHJpdmVycy9maXJtd2Fy
ZS9tZXNvbi9tZXNvbl9zbS5jCmluZGV4IDM2ZWYwODlmNzE0Ni4uMmM3M2EyMmNhMmFmIDEwMDY0
NAotLS0gYS9kcml2ZXJzL2Zpcm13YXJlL21lc29uL21lc29uX3NtLmMKKysrIGIvZHJpdmVycy9m
aXJtd2FyZS9tZXNvbi9tZXNvbl9zbS5jCkBAIC0xOTcsNyArMTk3LDcgQEAgRVhQT1JUX1NZTUJP
TChtZXNvbl9zbV9jYWxsX3JlYWQpOwogICoKICAqIFJldHVybjoJc2l6ZSBvZiBzZW50IGRhdGEg
b24gc3VjY2VzcywgYSBuZWdhdGl2ZSB2YWx1ZSBvbiBlcnJvcgogICovCi1pbnQgbWVzb25fc21f
Y2FsbF93cml0ZShzdHJ1Y3QgbWVzb25fc21fZmlybXdhcmUgKmZ3LCB2b2lkICpidWZmZXIsCitp
bnQgbWVzb25fc21fY2FsbF93cml0ZShzdHJ1Y3QgbWVzb25fc21fZmlybXdhcmUgKmZ3LCBjb25z
dCB2b2lkICpidWZmZXIsCiAJCQl1bnNpZ25lZCBpbnQgc2l6ZSwgdW5zaWduZWQgaW50IGNtZF9p
bmRleCwgdTMyIGFyZzAsCiAJCQl1MzIgYXJnMSwgdTMyIGFyZzIsIHUzMiBhcmczLCB1MzIgYXJn
NCkKIHsKZGlmZiAtLWdpdCBhL2RyaXZlcnMvbnZtZW0vbWVzb24tZWZ1c2UuYyBiL2RyaXZlcnMv
bnZtZW0vbWVzb24tZWZ1c2UuYwppbmRleCBjNGU0NTdjNWNjYzAuLjVkYTcyNjUxZWUwNSAxMDA2
NDQKLS0tIGEvZHJpdmVycy9udm1lbS9tZXNvbi1lZnVzZS5jCisrKyBiL2RyaXZlcnMvbnZtZW0v
bWVzb24tZWZ1c2UuYwpAQCAtMjAsNyArMjAsNyBAQCBzdGF0aWMgaW50IG1lc29uX2VmdXNlX3Jl
YWQodm9pZCAqY29udGV4dCwgdW5zaWduZWQgaW50IG9mZnNldCwKIAlzdHJ1Y3QgbWVzb25fc21f
ZmlybXdhcmUgKmZ3ID0gY29udGV4dDsKIAlpbnQgcmV0OwogCi0JcmV0ID0gbWVzb25fc21fY2Fs
bF9yZWFkKGZ3LCAodTggKil2YWwsIGJ5dGVzLCBTTV9FRlVTRV9SRUFELCBvZmZzZXQsCisJcmV0
ID0gbWVzb25fc21fY2FsbF9yZWFkKGZ3LCB2YWwsIGJ5dGVzLCBTTV9FRlVTRV9SRUFELCBvZmZz
ZXQsCiAJCQkJIGJ5dGVzLCAwLCAwLCAwKTsKIAlpZiAocmV0IDwgMCkKIAkJcmV0dXJuIHJldDsK
QEAgLTM2LDcgKzM2LDcgQEAgc3RhdGljIGludCBtZXNvbl9lZnVzZV93cml0ZSh2b2lkICpjb250
ZXh0LCB1bnNpZ25lZCBpbnQgb2Zmc2V0LAogCXN0cnVjdCBtZXNvbl9zbV9maXJtd2FyZSAqZncg
PSBjb250ZXh0OwogCWludCByZXQ7CiAKLQlyZXQgPSBtZXNvbl9zbV9jYWxsX3dyaXRlKGZ3LCAo
dTggKil2YWwsIGJ5dGVzLCBTTV9FRlVTRV9XUklURSwgb2Zmc2V0LAorCXJldCA9IG1lc29uX3Nt
X2NhbGxfd3JpdGUoZncsIHZhbCwgYnl0ZXMsIFNNX0VGVVNFX1dSSVRFLCBvZmZzZXQsCiAJCQkJ
ICBieXRlcywgMCwgMCwgMCk7CiAJaWYgKHJldCA8IDApCiAJCXJldHVybiByZXQ7CmRpZmYgLS1n
aXQgYS9pbmNsdWRlL2xpbnV4L2Zpcm13YXJlL21lc29uL21lc29uX3NtLmggYi9pbmNsdWRlL2xp
bnV4L2Zpcm13YXJlL21lc29uL21lc29uX3NtLmgKaW5kZXggM2I5MGI0OWQwNTUyLi5lN2ZiOGI4
NTYxZWQgMTAwNjQ0Ci0tLSBhL2luY2x1ZGUvbGludXgvZmlybXdhcmUvbWVzb24vbWVzb25fc20u
aAorKysgYi9pbmNsdWRlL2xpbnV4L2Zpcm13YXJlL21lc29uL21lc29uX3NtLmgKQEAgLTIyLDcg
KzIyLDcgQEAgc3RydWN0IG1lc29uX3NtX2Zpcm13YXJlOwogCiBpbnQgbWVzb25fc21fY2FsbChz
dHJ1Y3QgbWVzb25fc21fZmlybXdhcmUgKmZ3LCB1bnNpZ25lZCBpbnQgY21kX2luZGV4LAogCQkg
IHMzMiAqcmV0LCB1MzIgYXJnMCwgdTMyIGFyZzEsIHUzMiBhcmcyLCB1MzIgYXJnMywgdTMyIGFy
ZzQpOwotaW50IG1lc29uX3NtX2NhbGxfd3JpdGUoc3RydWN0IG1lc29uX3NtX2Zpcm13YXJlICpm
dywgdm9pZCAqYnVmZmVyLAoraW50IG1lc29uX3NtX2NhbGxfd3JpdGUoc3RydWN0IG1lc29uX3Nt
X2Zpcm13YXJlICpmdywgY29uc3Qgdm9pZCAqYnVmZmVyLAogCQkJdW5zaWduZWQgaW50IGJfc2l6
ZSwgdW5zaWduZWQgaW50IGNtZF9pbmRleCwgdTMyIGFyZzAsCiAJCQl1MzIgYXJnMSwgdTMyIGFy
ZzIsIHUzMiBhcmczLCB1MzIgYXJnNCk7CiBpbnQgbWVzb25fc21fY2FsbF9yZWFkKHN0cnVjdCBt
ZXNvbl9zbV9maXJtd2FyZSAqZncsIHZvaWQgKmJ1ZmZlciwKLS0gCjIuNTYuMQoKCl9fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCmxpbnV4LWFtbG9naWMgbWFp
bGluZyBsaXN0CmxpbnV4LWFtbG9naWNAbGlzdHMuaW5mcmFkZWFkLm9yZwpodHRwOi8vbGlzdHMu
aW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LWFtbG9naWMK
