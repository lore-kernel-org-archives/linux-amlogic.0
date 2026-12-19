Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58A8B606A32F
	for <linux-amlogic@archiver.kernel.org>; Sat, 19 Dec 2026 22:21:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=LkCfiVLv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=YdZOC8I2eDSczUbGSJNWTtyWlHNcVS1rW46JyyLRLSQ=; b=LkCfiVLvgZRY6D77zBOsOrG9dB
	eYe+QNbdYG2a76dX+rK1KAmd0B6Dsd6Cil4zKGYcs6rC6KhtAH1JT48SfQpTDcFO+gNMlCQtMIBT1
	E6nJaYAbTBIyeP8NzT9h41sU2YQqUGxV6koCts3CyGKIeYgYbvd3pJP8Z9PUBACk2y0HICukb/zL3
	vqMyHDjYqkstn9wnWsQoNJ+AU7tn++nGy8X+K0b1FyYkVCmOfCYvjpZ0yCV8joLhEO3unuELk/70H
	GAVJM546nArAJg3RQyD3+rxrND4DMgWbJndAMVTCUUw2A7r5OksOY7j2usvUF95pZWrq3arzsM7qS
	9MhY06YA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xf2nN-00000005Mmw-0Ik6;
	Sat, 19 Dec 2026 22:20:53 +0000
Received: from linkmauve.fr ([82.65.109.163])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xf2nJ-00000005MlD-2Co3;
	Sat, 19 Dec 2026 22:20:51 +0000
Received: by linkmauve.fr (Postfix, from userid 1000)
	id F0D3E72DB7C6; Sat, 19 Dec 2026 23:20:43 +0100 (CET)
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
Subject: [PATCH v8 0/3] nvmem: migrate to const void * in reg_write
Date: Sat, 19 Dec 2026 23:20:35 +0100
Message-ID: <20261219222040.1846187-1-linkmauve@linkmauve.fr>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261219_142049_721201_134A55C2 
X-CRM114-Status: GOOD (  16.60  )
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
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhpcyBjYWxsYmFjayB1c2VkIHRvIHRha2UgYSBtdXRhYmxlIHZvaWQgKiBmb3Igbm8gcmVhc29u
LCB3aGljaCBjYXVzZXMKdGhlIGNvbXBpbGVyIHRvIGJlIHVuYXdhcmUgdGhhdCB0aGUgdmFsIGJ1
ZmZlciBzaG91bGQgbmV2ZXIgYmUgbW9kaWZpZWQKYnkgdGhlIGNhbGxiYWNrLgoKVGhpcyB3YXMg
Zm91bmQgd2hpbGUgZHJhZnRpbmcgdGhlIG52bWVtLXByb3ZpZGVyIFJ1c3QgYWJzdHJhY3Rpb24u
CgpUaGFua3MgdG8gdGhlIGd1aWRhbmNlIG9mIEFuZHkgU2hldmNoZW5rbywgdGhpcyBub3cgaW50
cm9kdWNlcyBhIG5ldwpjYWxsYmFjayBhbmQgZGVwcmVjYXRlcyB0aGUgZXhpc3Rpbmcgb25lLCB3
aXRoIHRoZSBnb2FsIG9mIHJlbmFtaW5nIHRoZQpuZXcgb25lIGludG8gdGhlIG9sZCBvbmUgb25j
ZSBubyB1c2VyIHJlbWFpbnMgaW4gdGhlIGtlcm5lbC4KCkNoYW5nZXMgc2luY2Ugdjc6Ci0gTGlu
ayB0byB2NzoKICBodHRwczovL2xvcmUua2VybmVsLm9yZy9ydXN0LWZvci1saW51eC8yMDI2MTAx
MjE5NTIxMy44NzU0MDMtMS1saW5rbWF1dmVAbGlua21hdXZlLmZyL1QvCi0gUmViYXNlIG9uIHRv
cCBvZiBsaW51eC1uZXh0IDIwMjYxMjE4LCB3aGljaCBoYWQgYSBmZXcgY2hhbmdlcyBpbgogIGNv
cmUuYywgYXMgd2VsbCBhcyBpbiB0aGUgaW14LW9jb3RwLXNjdSBhbmQgc3ByZC1lZnVzZSBkcml2
ZXJzLAogIGhvcGVmdWxseSBpbiB0aW1lIGZvciA3LjUgdGhpcyB0aW1lLgoKQ2hhbmdlcyBzaW5j
ZSB2NjoKLSBMaW5rIHRvIHY2OgogIGh0dHBzOi8vbG9yZS5rZXJuZWwub3JnL3J1c3QtZm9yLWxp
bnV4LzIwMjYwOTIwMTExMDAwLjI0MDQxMzEtMS1saW5rbWF1dmVAbGlua21hdXZlLmZyL1QvCi0g
UmViYXNlIG9uIHRvcCBvZiBsaW51eC1uZXh0IDIwMjYxMDEyLCB3aGljaCBoYWQgYSBmZXcgY2hh
bmdlcyBpbgogIGNvcmUuYy4KLSBEcm9wIHRoZSBmb3VydGggcGF0Y2gsIHRoZSBDT01QSUxFX1RF
U1QgZml4LCBzaW5jZSBpdCB3YXMgdW5yZXZpZXdlZAogIGFuZCBjYW4gZ28gaW50byBpdHMgb3du
IHNlcmllcy4KLSBGaXggYSBwb3RlbnRpYWwgYnVnIGZvdW5kIGJ5IGEgYm90LCBpbiB0aGUgcmVw
b3J0ZWQgbmFtZSBvZiB0aGUKICBkZXZfd2FybigpLgotIEFkZCB0aGUgY29sbGVjdGVkIFJldmll
d2VkLWJ5IHRhZy4KCkNoYW5nZXMgc2luY2UgdjU6Ci0gTGluayB0byB2NToKICBodHRwczovL2xv
cmUua2VybmVsLm9yZy9ydXN0LWZvci1saW51eC8yMDI2MDgwNDEzNTk0MC4yMzc4NzM3LTEtbGlu
a21hdXZlQGxpbmttYXV2ZS5mci9ULwotIEFkZCBhIGRldl93YXJuKCkgd2hlbiByZWdpc3Rlcmlu
ZyBhIG52bWVtIGRyaXZlciB3aXRoIGEgZGVwcmVjYXRlZAogIHJlZ193cml0ZSBjYWxsYmFjay4K
LSBBZGQgYSBmb3VydGggcGF0Y2ggZW5hYmxpbmcgQ09NUElMRV9URVNUIG9uIHRocmVlIG1vcmUg
bnZtZW0gZHJpdmVycywKICB3aGljaCBmb3Jnb3QgdG8gZGVwZW5kIG9uIHRoYXQgY29uZmlnLgot
IFJlbW92ZSBhIGZldyB1bm5lZWRlZCAodm9pZCAqKSBhbmQgKGNvbnN0IHZvaWQgKikgY2FzdHMg
aW4gY29yZS5jLgoKQ2hhbmdlcyBzaW5jZSB2NDoKLSBMaW5rIHRvIHY0OgogIGh0dHBzOi8vbG9y
ZS5rZXJuZWwub3JnL3J1c3QtZm9yLWxpbnV4LzIwMjYwNzI2MTMxNzI0LjE1Mjk5LTEtbGlua21h
dXZlQGxpbmttYXV2ZS5mci9ULwotIFJlYmFzZSBvbiB0b3Agb2YgbGludXgtbmV4dCAyMDI2MDgw
MywgdGhlIHByZXZpb3VzIHNlcmllcyBkaWRu4oCZdCBhcHBseQogIGFueSBtb3JlIGR1ZSB0byBj
aGFuZ2VzIGluIGNvcmUuYy4KLSBBbHNvIGNvbnZlcnQgdGhlIGF0MjQsIGF0MjUsIGVlcHJvbV85
M3h4NDYgYW5kIG0yNGxyIGRyaXZlcnMgdG8gdGhlCiAgbmV3IHJlZ193cml0ZV9jb25zdCBjYWxs
YmFjaywgdGhlc2Ugd2VyZSBtaXNzZWQgYmVjYXVzZSB0aGV5IGdvdCBtb3ZlZAogIHRvIHRoZSBu
dm1lbSBkaXJlY3RvcnkgaW4gbGludXgtbmV4dCBiZXR3ZWVuIHYzIGFuZCB2NC4KCkNoYW5nZXMg
c2luY2UgdjM6Ci0gTGluayB0byB2MzoKICBodHRwczovL2xvcmUua2VybmVsLm9yZy9ydXN0LWZv
ci1saW51eC8yMDI2MDcxNjE0MjQxNS4yODcxOC0xLWxpbmttYXV2ZUBsaW5rbWF1dmUuZnIvVC8K
LSBEcm9wIEFwcGxlIFNQTUkgcGF0Y2gsIHdoaWNoIGhhZCBhbHJlYWR5IGJlZW4gaW5kZXBlbmRl
bnRseSBpbmNsdWRlZAogIGluIGxpbnV4LW5leHQgYXMgNzA4OTE3MGUxZGYxNjBmNWY4ZmIzOTVi
YzVhYTJlMjY5N2I0ZTg5Ni4KLSBSZXdvcmQgdGhlIGNvdmVyIGxldHRlcuKAmXMgc3ViamVjdC4K
LSBSZW9yZGVyIHRoZSBtZXNvbiBmaXJtd2FyZSBwYXRjaCBiZWZvcmUgdGhlIG90aGVyIG9uZXMs
IHNvIHRoYXQgZXZlcnkKICBjb21taXQgaXMgYWx3YXlzIHdvcmtpbmcgY29ycmVjdGx5LgoKQ2hh
bmdlcyBzaW5jZSB2MjoKLSBMaW5rIHRvIHYyOgogIGh0dHBzOi8vbG9yZS5rZXJuZWwub3JnL3J1
c3QtZm9yLWxpbnV4L2FsakFxQk5WWFYxYVZKcXhAbHVuYS9ULwotIFJlYmFzZSBvbiB0b3Agb2Yg
bGludXgtbmV4dC9tYXN0ZXIuCi0gRml4IGxvZ2ljIGVycm9yIHdoaWNoIG1hZGUgYWxsIGRldmlj
ZXMgcmVhZC1vbmx5LgotIFJlbW92ZSBhIGJsYW5rZXQgY2FzdCBvZiBmdW5jdGlvbiBwb2ludGVy
cyB0byB2b2lkICogaW4KICBhcHBsZS1zcG1pLW52bWVtIChwYXRjaCAzKS4KLSBBbHNvIGZpeCBj
b25zdG5lc3Mgb2Ygd3JpdGUgYnVmZmVyIGluIGZpcm13YXJlOiBtZXNvbiwgd2hpY2ggaXMgdXNl
ZAogIGV4Y2x1c2l2ZWx5IGJ5IG1lc29uLWVmdXNlIChwYXRjaCA0KS4KLSBSZS1yZXZpZXcgYWxs
IGNoYW5nZXMgdG8gbWFrZSBzdXJlIHRoZSBwYXNzZWQgdHlwZXMgYXJlIG1vcmUgY29ycmVjdAog
IHRoYW4gdGhleSB3ZXJlIGJlZm9yZS4KLSBBY3R1YWxseSB0ZXN0IHdpdGggQ09NUElMRV9URVNU
LCB3aGljaCBJIGZvcmdvdCB0byBlbmFibGUgYmVmb3Jl4oCmCgpDaGFuZ2VzIHNpbmNlIHYxOgot
IExpbmsgdG8gdjE6CiAgaHR0cHM6Ly9sb3JlLmtlcm5lbC5vcmcvcnVzdC1mb3ItbGludXgvMjAy
NjA3MTUxNzUyMjkuMjQ2NzItMS1saW5rbWF1dmVAbGlua21hdXZlLmZyLwotIFJlbW92ZWQgYWxs
IGNoYW5nZXMgdG8gb3RoZXIgc3Vic3lzdGVtcyB0aGFuIG52bWVtLgotIEFkZGVkIGEgbmV3IHJl
Z193cml0ZV9jb25zdCBjYWxsYmFjayBpbnN0ZWFkIG9mIGNoYW5naW5nIHRoZSBleGlzaXRuZwog
IHJlZ193cml0ZS4KLSBEZXByZWNhdGVkIHRoZSBleGlzdGluZyByZWdfd3JpdGUgY2FsbGJhY2ss
IGl0IHdpbGwgZ2V0IHJlbW92ZWQgb25jZQogIGFsbCB1c2VycyBpbiB0aGUga2VybmVsIHdpbGwg
YmUgZG9uZSBtaWdyYXRpbmcgdG8gdGhlIG5ldyBvbmUuCgpMaW5rIE1hdXZlICgzKToKICBmaXJt
d2FyZTogbWVzb246IHBhc3MgYSBjb25zdCBidWZmZXIgdG8gbWVzb25fc21fY2FsbF93cml0ZSgp
CiAgbnZtZW06IGNvcmU6IGRlcHJlY2F0ZSByZWdfd3JpdGUgY2FsbGJhY2sgd2l0aCByZWdfd3Jp
dGVfY29uc3QKICBudm1lbTogbWFrZSBhbGwgcmVnX3dyaXRlIGNhbGxiYWNrcyB0YWtlIGNvbnN0
IHZvaWQgKgoKIGRyaXZlcnMvZmlybXdhcmUvbWVzb24vbWVzb25fc20uYyAgICAgICB8ICAyICst
CiBkcml2ZXJzL252bWVtL2FwcGxlLXNwbWktbnZtZW0uYyAgICAgICAgfCAgNCArKy0tCiBkcml2
ZXJzL252bWVtL2F0MjQuYyAgICAgICAgICAgICAgICAgICAgfCAgNiArKystLS0KIGRyaXZlcnMv
bnZtZW0vYXQyNS5jICAgICAgICAgICAgICAgICAgICB8ICA0ICsrLS0KIGRyaXZlcnMvbnZtZW0v
YmNtLW9jb3RwLmMgICAgICAgICAgICAgICB8ICA4ICsrKystLS0tCiBkcml2ZXJzL252bWVtL2Nv
cmUuYyAgICAgICAgICAgICAgICAgICAgfCAyNCArKysrKysrKysrKysrKysrLS0tLS0tLS0KIGRy
aXZlcnMvbnZtZW0vZWVwcm9tXzkzeHg0Ni5jICAgICAgICAgICB8ICA2ICsrKy0tLQogZHJpdmVy
cy9udm1lbS9pbXgtb2NvdHAtc2N1LmMgICAgICAgICAgIHwgIDYgKysrLS0tCiBkcml2ZXJzL252
bWVtL2lteC1vY290cC5jICAgICAgICAgICAgICAgfCAgNiArKystLS0KIGRyaXZlcnMvbnZtZW0v
aW50ZXJuYWxzLmggICAgICAgICAgICAgICB8ICAxICsKIGRyaXZlcnMvbnZtZW0vbGFuOTY2Mi1v
dHBjLmMgICAgICAgICAgICB8ICA2ICsrKy0tLQogZHJpdmVycy9udm1lbS9scGMxOHh4X2VlcHJv
bS5jICAgICAgICAgIHwgIDYgKysrLS0tCiBkcml2ZXJzL252bWVtL20yNGxyLmMgICAgICAgICAg
ICAgICAgICAgfCAgNCArKy0tCiBkcml2ZXJzL252bWVtL21heDc3NzU5LW52bWVtLmMgICAgICAg
ICAgfCAgNCArKy0tCiBkcml2ZXJzL252bWVtL21lc29uLWVmdXNlLmMgICAgICAgICAgICAgfCAg
OCArKysrLS0tLQogZHJpdmVycy9udm1lbS9xY29tLXNwbWktc2RhbS5jICAgICAgICAgIHwgIDYg
KysrLS0tCiBkcml2ZXJzL252bWVtL3FmcHJvbS5jICAgICAgICAgICAgICAgICAgfCAgNiArKyst
LS0KIGRyaXZlcnMvbnZtZW0vcmF2ZS1zcC1lZXByb20uYyAgICAgICAgICB8ICA2ICsrKy0tLQog
ZHJpdmVycy9udm1lbS9zbnZzX2xwZ3ByLmMgICAgICAgICAgICAgIHwgIDQgKystLQogZHJpdmVy
cy9udm1lbS9zcHJkLWVmdXNlLmMgICAgICAgICAgICAgIHwgIDQgKystLQogZHJpdmVycy9udm1l
bS9zdG0zMi1ic2VjLW9wdGVlLXRhLmMgICAgIHwgIDIgKy0KIGRyaXZlcnMvbnZtZW0vc3RtMzIt
YnNlYy1vcHRlZS10YS5oICAgICB8ICA0ICsrLS0KIGRyaXZlcnMvbnZtZW0vc3RtMzItcm9tZW0u
YyAgICAgICAgICAgICB8IDEwICsrKysrLS0tLS0KIGRyaXZlcnMvbnZtZW0venlucW1wX252bWVt
LmMgICAgICAgICAgICB8ICA2ICsrKy0tLQogaW5jbHVkZS9saW51eC9maXJtd2FyZS9tZXNvbi9t
ZXNvbl9zbS5oIHwgIDIgKy0KIGluY2x1ZGUvbGludXgvbnZtZW0tcHJvdmlkZXIuaCAgICAgICAg
ICB8ICA2ICsrKysrLQogMjYgZmlsZXMgY2hhbmdlZCwgODIgaW5zZXJ0aW9ucygrKSwgNjkgZGVs
ZXRpb25zKC0pCgoKYmFzZS1jb21taXQ6IDFjNzA4NWI3YjFjMWFmN2E0OTFhN2M4Mjc1ZjAyYWNi
ODUzZTQwNDUKLS0gCjIuNTYuMQoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fCmxpbnV4LWFtbG9naWMgbWFpbGluZyBsaXN0CmxpbnV4LWFtbG9naWNAbGlz
dHMuaW5mcmFkZWFkLm9yZwpodHRwOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3Rp
bmZvL2xpbnV4LWFtbG9naWMK
