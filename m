Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C146606A6B7
	for <linux-amlogic@archiver.kernel.org>; Wed,  2 Dec 2026 10:44:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=VqL6aDI1;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A/Et+ppC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Tg41HaXahJJWUdlafVdJ/tQWjgezgibmxHRy15rKudk=; b=VqL6aDI1HmVyctH7st0V20s+It
	B9ZI4Pxs+27LoiWl+UlZIJwGvSJ2/57c2FX7lqs7ON9veeGuHhBWo+t7CRMuEQqgbLvWHItPkfvSM
	2XLUO0luZm/RNfebjbLunzrjl5babXcSeyK7adeGzZwPa/i5mNVenZJMwRgmR2KwphseoG+gtU8lC
	UmjKokEGAq8p0d7+8IKxOYGNdGEKlTirxqpOrVkmVAWptukGdliIYOfCzz1ZiNEJ8PBZ0YbSnrQxy
	llb7r6JjV8Sv0V6ToG9RuPFABrKjHuUMKNrGl/gXng9vWjL045jwZMlKN4S4wRKlrF0qSH56IDqca
	oxHXAmuw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYhog-0000000BDNV-0rCp;
	Wed, 02 Dec 2026 10:44:02 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYhof-0000000BDN0-3bBX
	for linux-amlogic@lists.infradead.org;
	Wed, 02 Dec 2026 10:44:01 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 9C2C444963;
	Wed,  2 Dec 2026 10:44:01 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 75EC61F00930;
	Wed,  2 Dec 2026 10:44:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796208241;
	bh=ir91qAWBkaxTqMXF7+qaMvcExZr07CrX2AZZGuyYgiE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=A/Et+ppCMkTqE71HyzUy6ppXPyVguIpoKvK4rUsvAjQC1XCCX7zPuhq0N7Dpv9UMy
	 5QESYyKq/V0CmMyihsO7CU/QmDDxhdInetSeFZZlz8Yz4F5ucAuRVOWo0jktF5/riC
	 JECVLViRxQN0Zu5KIg5ki+D4YYay6oN6Kenv7w8I5ORmPCPoz6RdEGr9fRzNRqUtQp
	 8EVu9LXefTvyCOvYZElvp68vvjNHGRiyY5/7VohwQc8dwO4BxEwVSvlRyiEG1Kx794
	 TFZaKeVN+9ttguBoLUb5S7St//tKq4ZIumB3sQrtArmVQGOl8lOtWfxSIbbjI6+YKb
	 ctXwwEGIEvNZQ==
Message-ID: <sashiko-outbox-245498@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v15 16/35] crypto: amlogic - Add support for AXG-series
To: "Jose Nieto" <jnieto.alaber@gmail.com>, "Corentin Labbe" <clabbe@baylibre.com>, "Herbert
 Xu" <herbert@gondor.apana.org.au>, "David S . Miller" <davem@davemloft.net>
Cc: linux-crypto@vger.kernel.org, linux-amlogic@lists.infradead.org, devicetree@vger.kernel.org, "Neil
 Armstrong" <neil.armstrong@linaro.org>, "Kevin Hilman" <khilman@baylibre.com>, "Jerome
 Brunet" <jbrunet@baylibre.com>, "Martin Blumenstingl" <martin.blumenstingl@googlemail.com>, "Rob
 Herring" <robh@kernel.org>, "Krzysztof Kozlowski" <krzk+dt@kernel.org>, "Conor
 Dooley" <conor+dt@kernel.org>, "Alexey Romanov" <romanov.alexey2000@gmail.com>
In-Reply-To: <20261202100714.115460-17-jnieto.alaber@gmail.com>
References: <20261202100714.115460-1-jnieto.alaber@gmail.com>
 <20261202100714.115460-17-jnieto.alaber@gmail.com>
Date: Wed, 02 Dec 2026 10:44:00 +0000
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
Ym9ndXMgMC1ieXRlIFNIQSBETUEgZGVzY3JpcHRvciBpbgogIG1lc29uX2hhc2hlcl9kb19vbmVf
cmVxdWVzdCgpCi0tCgpjb21taXQgNmIzNGY2ZDI4MTk0YWE1NDEwZjY1OTY4NDMzNmM0NjU4MTQ4
MGM3MwpBdXRob3I6IEFsZXhleSBSb21hbm92IDxyb21hbm92LmFsZXhleTIwMDBAZ21haWwuY29t
PgoKY3J5cHRvOiBhbWxvZ2ljIC0gQWRkIHN1cHBvcnQgZm9yIEFYRy1zZXJpZXMKClRoaXMgY29t
bWl0IGFkZHMgcGxhdGZvcm0gZGF0YSBhbmQgdGhlIGRldmljZSB0cmVlIG1hdGNoIGVudHJ5IGZv
ciB0aGUKQW1sb2dpYyBBWEcgY3J5cHRvIGFjY2VsZXJhdG9yLCBlbmFibGluZyBoYXJkd2FyZSBo
YXNoaW5nIHdpdGggdGhyZWUgc2V0dXAKZGVzY3JpcHRvcnMuCgo+IGRpZmYgLS1naXQgYS9kcml2
ZXJzL2NyeXB0by9hbWxvZ2ljL2FtbG9naWMtZ3hsLWNvcmUuYyBiL2RyaXZlcnMvY3J5cHRvL2Ft
bG9naWMvYW1sb2dpYy1neGwtY29yZS5jCj4gaW5kZXggMGZiMGRhMjBlMDZiMi4uMDhkODlkYjE0
Nzg4YSAxMDA2NDQKPiAtLS0gYS9kcml2ZXJzL2NyeXB0by9hbWxvZ2ljL2FtbG9naWMtZ3hsLWNv
cmUuYwo+ICsrKyBiL2RyaXZlcnMvY3J5cHRvL2FtbG9naWMvYW1sb2dpYy1neGwtY29yZS5jCj4g
QEAgLTI5MCw2ICsyOTAsMTQgQEAgc3RhdGljIGNvbnN0IHN0cnVjdCBtZXNvbl9wZGF0YSBtZXNv
bl9nMTJhX3BkYXRhID0gewo+ICAJLnN1cHBvcnRfMTkyYml0X2tleSA9IGZhbHNlLAo+ICB9Owo+
ICAKPiArc3RhdGljIGNvbnN0IHN0cnVjdCBtZXNvbl9wZGF0YSBtZXNvbl9heGdfcGRhdGEgPSB7
Cj4gKwkuZGVzY3NfcmVnID0gMHgwLAo+ICsJLnN0YXR1c19yZWcgPSAweDgsCj4gKwkuc2V0dXBf
ZGVzY19jbnQgPSAzLAo+ICsJLmhhc2hlcl9zdXBwb3J0ZWQgPSB0cnVlLAo+ICsJLnN1cHBvcnRf
MTkyYml0X2tleSA9IHRydWUsCj4gK307CgpbU2V2ZXJpdHk6IEhpZ2hdCkNhbiBlbmFibGluZyBo
YXNoZXJfc3VwcG9ydGVkIGhlcmUgc3VibWl0IGEgYm9ndXMgMC1ieXRlIFNIQSBETUEgZGVzY3Jp
cHRvcgpmcm9tIHBoeXNpY2FsIGFkZHJlc3MgMCBpbiBtZXNvbl9oYXNoZXJfZG9fb25lX3JlcXVl
c3QoKSBkdXJpbmcgaW5jcmVtZW50YWwKY3J5cHRvX2FoYXNoX3VwZGF0ZSgpIGNhbGxzLCBjb3Jy
dXB0aW5nIHRoZSBoYXNoIHN0YXRlPwoKT24gYW55IG5vbi1maW5hbCB1cGRhdGUgYWZ0ZXIgdGhl
IGZpcnN0IGJsb2NrIGhhcyBiZWVuIGhhc2hlZCAoc28KcmN0eC0+YmVnaW5fcmVxIGFuZCByY3R4
LT5maW5hbF9yZXEgYXJlIGJvdGggZmFsc2UpLAptZXNvbl9zZXR1cF9zdGF0ZV9kZXNjcygpIHJ1
bnMgYXQgdGhlIHN0YXJ0IG9mIHRoZSBsb29wIGFuZCBhZHZhbmNlcwpjdHgudGxvZmZzZXQgYnkg
c2V0dXBfZGVzY19jbnQgKDMgb24gQVhHKSBiZWZvcmUgY2hlY2tpbmcgd2hldGhlciBhIGZ1bGwK
YmxvY2sgaXMgcmVhZHkuICBXaGVuIHRoZSB1cGRhdGUgb25seSBwcm92aWRlcyBsZW4gPCBibG9j
a3NpemUgYnl0ZXMsIHRoZQpsb29wIGNvcGllcyB0aGVtIGludG8gcmN0eC0+cGFydGlhbCBhbmQg
c2V0cyBjdHgubmJ5dGVzIHRvIDAsIGxlYXZpbmcKY3R4LnRvZG8gYW5kIGN0eC5zcmNfYWRkciBh
dCAwIHdoaWxlIGN0eC50bG9mZnNldCBpcyBub24temVybzoKCmRyaXZlcnMvY3J5cHRvL2FtbG9n
aWMvYW1sb2dpYy1neGwtaGFzaGVyLmM6bWVzb25faGFzaGVyX2RvX29uZV9yZXF1ZXN0KCkgewog
ICAgLi4uCgkJbWVzb25fc2V0dXBfc3RhdGVfZGVzY3MoJmN0eCk7CgoJCWlmIChyY3R4LT5wYXJ0
aWFsX3NpemUgJiYgcmN0eC0+cGFydGlhbF9zaXplIDwgYmxvY2tzaXplKSB7CgkJCXJldCA9IG1l
c29uX2ZpbGxfcGFydGlhbF9idWZmZXIoJmN0eCwgbGVuKTsKCQkJaWYgKHJldCkKCQkJCWdvdG8g
ZmFpbDsKCQl9IGVsc2UgaWYgKGxlbiAmJiBsZW4gPCBibG9ja3NpemUpIHsKCQkJbWVtY3B5KHJj
dHgtPnBhcnRpYWwsIHNnX3ZpcnQoY3R4LnNyY19zZykgKyBjdHguc3JjX29mZnNldCwgbGVuKTsK
CgkJCXJjdHgtPnBhcnRpYWxfc2l6ZSA9IGxlbjsKCQkJY3R4Lm5ieXRlcyAtPSBsZW47CgkJCWN0
eC5zcmNfb2Zmc2V0ICs9IGxlbjsKCQl9CiAgICAuLi4KCQlpZiAoIWN0eC50b2RvICYmIGN0eC5u
Ynl0ZXMpCgkJCWNvbnRpbnVlOwoKCQlpZiAoIWN0eC50b2RvICYmICFyY3R4LT5maW5hbF9yZXEg
JiYgIWN0eC50bG9mZnNldCkKCQkJY29udGludWU7CgoJCWlmIChtZXNvbl9zZXR1cF9kYXRhX2Rl
c2NzKCZjdHgpKSB7CgkJCXJldCA9IG1lc29uX2tpY2tfaGFyZHdhcmUoJmN0eCk7CiAgICAuLi4K
fQoKQmVjYXVzZSBjdHgubmJ5dGVzIGlzIDAgYW5kIGN0eC50bG9mZnNldCBpcyBub24temVybywg
Ym90aCBjb250aW51ZSBjaGVja3MKYXJlIHNraXBwZWQgYW5kIG1lc29uX3NldHVwX2RhdGFfZGVz
Y3MoKSBxdWV1ZXMgYW5kIGtpY2tzIGEgMC1sZW5ndGggZGF0YQpkZXNjcmlwdG9yIHdpdGggY3R4
LnNyY19hZGRyID09IDAuICBMYXRlciBjb21taXQgImNyeXB0bzogYW1sb2dpYzogaGFzaGVyOgph
ZGQgb25lLXNob3QgZGlnZXN0IHBhdGgiIGFkZHMgYSBjaGVjayBmb3IgcmN0eC0+ZmluYWxfcmVx
LCBidXQgbm9uLWZpbmFsCnVwZGF0ZXMgc3RpbGwgZmFsbCB0aHJvdWdoLgoKLS0gClNhc2hpa28g
QUkgcmV2aWV3IMK3IGh0dHBzOi8vc2FzaGlrby5kZXYvIy9wYXRjaHNldC8yMDI2MTIwMjEwMDcx
NC4xMTU0NjAtMS1qbmlldG8uYWxhYmVyQGdtYWlsLmNvbT9wYXJ0PTE2CgpfX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpsaW51eC1hbWxvZ2ljIG1haWxpbmcg
bGlzdApsaW51eC1hbWxvZ2ljQGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0cDovL2xpc3RzLmluZnJh
ZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1hbWxvZ2ljCg==
