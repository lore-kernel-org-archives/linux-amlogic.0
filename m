Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0359F606A698
	for <linux-amlogic@archiver.kernel.org>; Wed,  2 Dec 2026 10:58:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=SGYY2+RH;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ToEHI4rI
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=owiBK04Ya0sbYMBkppRtXTGgGudN/Q/7H1C4RhCqINk=; b=SGYY2+RHPUnxSIJvU/lWVqdZvD
	9sGLa+fzOHQD88ixznXT1YrcVV6lML05D79HzxN8ThMD1fCd2eoTzOM7S+ygmsRcPPCxrYU4mSoTZ
	1gTZvYEvq9fYRkTVNm2cFKIkNlrF99F+hAqFLY/dMJIAMcsdFls6b2VZ/nlD0p9zFRR5RBUiBHvU5
	ZiKY9QqC0/nzdla656CKu0p8dq6OYbhRB7LejJUZVmXKtT4kVurZWK5dqWwiO7x3iv8Mobjoe1xkV
	rgpv/80r1m0eZTv7MoDFu9d6HTAi8WszPq7P+pNdgo+i4STUcfrFwuZJUkLYmRCROQQDSu4sIOv6t
	XJkkmZZg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYi2O-0000000BFT1-0EmZ;
	Wed, 02 Dec 2026 10:58:12 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYi2N-0000000BFSZ-0dP2
	for linux-amlogic@lists.infradead.org;
	Wed, 02 Dec 2026 10:58:11 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 3D95E626DC;
	Wed,  2 Dec 2026 10:58:10 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 516071F0092F;
	Wed,  2 Dec 2026 10:58:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796209089;
	bh=BNV4W6wv0YAR8XC3VdYwFRFMoMUQMD2xxKPEImpxgck=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ToEHI4rIQGgKy67hz44+9us8v5zik7CC2ipY1lXcjryLFzm+mJBtXMyQBar1oMbVG
	 h1BYI8nhJcKUZc0vp8+s3ygpKWWi+AH9iuHvVoyuNIq7xIZZAebZnZVBHq9El2Pt5r
	 l/cd3Xigr0lXR087rYNdHIgQ/sxQu3v32Q0KnNu+qBxm8etbC/ImSem6Db/ppp5erf
	 /Ce0akcPO3qwLwvMfheaNSAwmqgNzaxmlbmyCzoqnByjM1M6iRE0UPE6QRrP/2oZ2g
	 nL8l3pyur6ew5//dtvlA5zCRmS+tuV+p6UrmTKfyBeVsonEjYcSKDkOK41Zwk/xIbD
	 snun06A15RnbQ==
Message-ID: <sashiko-outbox-245539@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v15 25/35] arm64: dts: amlogic: axg: add crypto node
To: "Jose Nieto" <jnieto.alaber@gmail.com>, "Corentin Labbe" <clabbe@baylibre.com>, "Herbert
 Xu" <herbert@gondor.apana.org.au>, "David S . Miller" <davem@davemloft.net>
Cc: linux-crypto@vger.kernel.org, linux-amlogic@lists.infradead.org, devicetree@vger.kernel.org, "Neil
 Armstrong" <neil.armstrong@linaro.org>, "Kevin Hilman" <khilman@baylibre.com>, "Jerome
 Brunet" <jbrunet@baylibre.com>, "Martin Blumenstingl" <martin.blumenstingl@googlemail.com>, "Rob
 Herring" <robh@kernel.org>, "Krzysztof Kozlowski" <krzk+dt@kernel.org>, "Conor
 Dooley" <conor+dt@kernel.org>, "Alexey Romanov" <romanov.alexey2000@gmail.com>
In-Reply-To: <20261202101036.116145-5-jnieto.alaber@gmail.com>
References: <20261202100714.115460-1-jnieto.alaber@gmail.com>
 <20261202101036.116145-1-jnieto.alaber@gmail.com>
 <20261202101036.116145-5-jnieto.alaber@gmail.com>
Date: Wed, 02 Dec 2026 10:58:08 +0000
X-BeenThere: linux-amlogic@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-amlogic.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-amlogic/>
List-Post: <mailto:linux-amlogic@lists.infradead.org>
List-Help: <mailto:linux-amlogic-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-amlogic>,
 <mailto:linux-amlogic-request@lists.infradead.org?subject=subscribe>
Reply-To: sashiko-reviews@lists.linux.dev
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "linux-amlogic" <linux-amlogic-bounces@lists.infradead.org>
X-Spam-Status: No, score=-8.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW0hpZ2hdIGNyeXB0bzogYW1sb2dpYzog
c3B1cmlvdXMgMC1ieXRlIERNQSBkZXNjIGluCiAgbWVzb25faGFzaGVyX2RvX29uZV9yZXF1ZXN0
KCkKLS0KCmNvbW1pdCBkNjQxM2ZmMjliNmYxYjZlODYyODc5ZTExOGFiM2M2ZWFlZjk1OGY0CkF1
dGhvcjogQWxleGV5IFJvbWFub3YgPHJvbWFub3YuYWxleGV5MjAwMEBnbWFpbC5jb20+Cgphcm02
NDogZHRzOiBhbWxvZ2ljOiBheGc6IGFkZCBjcnlwdG8gbm9kZQoKVGhpcyBjb21taXQgYWRkcyB0
aGUgY3J5cHRvIGVuZ2luZSBkZXZpY2UgdHJlZSBub2RlIHRvIG1lc29uLWF4Zy5kdHNpIHRvCmVu
YWJsZSBoYXJkd2FyZSBTSEExLzIyNC8yNTYgYW5kIEFFUyBzdXBwb3J0IG9uIEFtbG9naWMgQVhH
IFNvQ3MuCgo+IGRpZmYgLS1naXQgYS9hcmNoL2FybTY0L2Jvb3QvZHRzL2FtbG9naWMvbWVzb24t
YXhnLmR0c2kgYi9hcmNoL2FybTY0L2Jvb3QvZHRzL2FtbG9naWMvbWVzb24tYXhnLmR0c2kKPiBp
bmRleCA1YjhlZjk4ZjZkMDNiLi5lNzU1YTAxOWIzODRiIDEwMDY0NAo+IC0tLSBhL2FyY2gvYXJt
NjQvYm9vdC9kdHMvYW1sb2dpYy9tZXNvbi1heGcuZHRzaQo+ICsrKyBiL2FyY2gvYXJtNjQvYm9v
dC9kdHMvYW1sb2dpYy9tZXNvbi1heGcuZHRzaQo+IEBAIC0zMjEsNiArMzIxLDEzIEBAIGV0aG1h
YzogZXRoZXJuZXRAZmYzZjAwMDAgewo+ICAJCQlzdGF0dXMgPSAiZGlzYWJsZWQiOwo+ICAJCX07
Cj4gIAo+ICsJCWNyeXB0bzogY3J5cHRvQGZmNjNlMDAwIHsKPiArCQkJY29tcGF0aWJsZSA9ICJh
bWxvZ2ljLGF4Zy1jcnlwdG8iOwo+ICsJCQlyZWcgPSA8MHgwIDB4ZmY2M2UwMDAgMHgwIDB4NDg+
Owo+ICsJCQlpbnRlcnJ1cHRzID0gPEdJQ19TUEkgMTgwIElSUV9UWVBFX0VER0VfUklTSU5HPjsK
PiArCQkJY2xvY2tzID0gPCZjbGtjIENMS0lEX0NMSzgxPjsKPiArCQl9Owo+ICsKPiAgCQlwY2ll
X3BoeTogcGh5QGZmNjQ0MDAwIHsKPiAgCQkJY29tcGF0aWJsZSA9ICJhbWxvZ2ljLGF4Zy1wY2ll
LXBoeSI7Cj4gIAkJCXJlZyA9IDwweDAgMHhmZjY0NDAwMCAweDAgMHgxYz47CgpbU2V2ZXJpdHk6
IEhpZ2hdCkluIGNvbW1pdCAiY3J5cHRvOiBhbWxvZ2ljIC0gSW50cm9kdWNlIGhhc2hlciIgZWFy
bGllciBpbiB0aGlzIHNlcmllcywgY2FuCm1lc29uX2hhc2hlcl9kb19vbmVfcmVxdWVzdCgpIGVt
aXQgYW5kIGV4ZWN1dGUgYSBzcHVyaW91cyAwLWJ5dGUgRE1BCmRlc2NyaXB0b3Igd2l0aCB0X3Ny
YyA9IDAgZHVyaW5nIG5vbi1maW5hbCBTSEEgdXBkYXRlcz8KCmRyaXZlcnMvY3J5cHRvL2FtbG9n
aWMvYW1sb2dpYy1neGwtaGFzaGVyLmM6bWVzb25faGFzaGVyX2RvX29uZV9yZXF1ZXN0KCkgewoJ
Li4uCglmb3IgKDs7KSB7CgkJLi4uCgkJbWVzb25fc2V0dXBfc3RhdGVfZGVzY3MoJmN0eCk7CgoJ
CWlmIChyY3R4LT5wYXJ0aWFsX3NpemUgJiYgcmN0eC0+cGFydGlhbF9zaXplIDwgYmxvY2tzaXpl
KSB7CgkJCXJldCA9IG1lc29uX2ZpbGxfcGFydGlhbF9idWZmZXIoJmN0eCwgbGVuKTsKCQkJaWYg
KHJldCkKCQkJCWdvdG8gZmFpbDsKCQl9IGVsc2UgaWYgKGxlbiAmJiBsZW4gPCBibG9ja3NpemUp
IHsKCQkJbWVtY3B5KHJjdHgtPnBhcnRpYWwsIHNnX3ZpcnQoY3R4LnNyY19zZykgKyBjdHguc3Jj
X29mZnNldCwgbGVuKTsKCgkJCXJjdHgtPnBhcnRpYWxfc2l6ZSA9IGxlbjsKCQkJY3R4Lm5ieXRl
cyAtPSBsZW47CgkJCWN0eC5zcmNfb2Zmc2V0ICs9IGxlbjsKCQl9IGVsc2UgaWYgKGxlbikgewoJ
CQkuLi4KCQl9CgkJLi4uCgkJaWYgKCFjdHgudG9kbyAmJiBjdHgubmJ5dGVzKQoJCQljb250aW51
ZTsKCgkJaWYgKCFjdHgudG9kbyAmJiByY3R4LT5maW5hbF9yZXEgJiYgcmN0eC0+cGFydGlhbF9z
aXplKQoJCQljb250aW51ZTsKCgkJaWYgKCFjdHgudG9kbyAmJiAhcmN0eC0+ZmluYWxfcmVxICYm
ICFjdHgudGxvZmZzZXQpCgkJCWNvbnRpbnVlOwoKCQlpZiAobWVzb25fc2V0dXBfZGF0YV9kZXNj
cygmY3R4KSkgewoJCQlyZXQgPSBtZXNvbl9raWNrX2hhcmR3YXJlKCZjdHgpOwoJCQlpZiAocmV0
KQoJCQkJZ290byBmYWlsOwoJCX0KCX0KfQoKV2hlbiBhIG5vbi1maW5hbCBtZXNvbl9zaGFfdXBk
YXRlKCkgcmVxdWVzdCBoYXMgYSBsZW5ndGggZ3JlYXRlciB0aGFuCmJsb2Nrc2l6ZSB0aGF0IGlz
IG5vdCBhIG11bHRpcGxlIG9mIGJsb2Nrc2l6ZSAoZm9yIGV4YW1wbGUsIDEwMCBieXRlcyksCnRo
ZSBmaXJzdCBpdGVyYXRpb24gcXVldWVzIHRoZSA2NC1ieXRlIGJsb2NrIGludG8gZmxvdy0+dGxb
MF0gd2l0aG91dApERVNDX0xBU1QgYW5kIGluY3JlbWVudHMgY3R4LnRsb2Zmc2V0IHRvIDEuICBU
aGUgc2Vjb25kIGl0ZXJhdGlvbiBjb3BpZXMKdGhlIHJlbWFpbmluZyAzNiBieXRlcyBpbnRvIHJj
dHgtPnBhcnRpYWwsIGxlYXZpbmcgY3R4Lm5ieXRlcyA9IDAsCmN0eC50b2RvID0gMCwgYW5kIGN0
eC5zcmNfYWRkciA9IDAuICBCZWNhdXNlIGN0eC50bG9mZnNldCBpcyBub24temVybywgYWxsCnRo
cmVlIGNvbnRpbnVlIGNoZWNrcyBmYWlsIGFuZCBtZXNvbl9zZXR1cF9kYXRhX2Rlc2NzKCkgYXBw
ZW5kcyBhIDAtYnl0ZQpkZXNjcmlwdG9yIGF0IHRfc3JjID0gMCB3aXRoIERFU0NfTEFTVCBiZWZv
cmUga2lja2luZyB0aGUgaGFyZHdhcmUsCmNvcnJ1cHRpbmcgdGhlIGludGVybWVkaWF0ZSBoYXNo
IHN0YXRlLgoKVGhlIHNhbWUgZmFsbHRocm91Z2ggaGFwcGVucyBvbiBhIHN1YnNlcXVlbnQgc3Vi
LWJsb2NrIHVwZGF0ZSBhZnRlcgpyY3R4LT5iZWdpbl9yZXEgaXMgZmFsc2UsIGJlY2F1c2UgbWVz
b25fc2V0dXBfc3RhdGVfZGVzY3MoKSBpbmNyZW1lbnRzCmN0eC50bG9mZnNldCBiZWZvcmUgdGhl
IHJlbWFpbmluZyBieXRlcyBhcmUgYnVmZmVyZWQgaW50byByY3R4LT5wYXJ0aWFsCndpdGggY3R4
LnRvZG8gPSAwLgoKLS0gClNhc2hpa28gQUkgcmV2aWV3IMK3IGh0dHBzOi8vc2FzaGlrby5kZXYv
Iy9wYXRjaHNldC8yMDI2MTIwMjEwMDcxNC4xMTU0NjAtMS1qbmlldG8uYWxhYmVyQGdtYWlsLmNv
bT9wYXJ0PTI1CgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
XwpsaW51eC1hbWxvZ2ljIG1haWxpbmcgbGlzdApsaW51eC1hbWxvZ2ljQGxpc3RzLmluZnJhZGVh
ZC5vcmcKaHR0cDovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1h
bWxvZ2ljCg==
