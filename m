Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4606606A329
	for <linux-amlogic@archiver.kernel.org>; Wed,  2 Dec 2026 11:01:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=TGPrkUHd;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ajvkEFee
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=NWQNMMYrUjSLohMyEVgz2oaolFwveGF/0zKtr1AT8h4=; b=TGPrkUHdzWvx3s8NX/0SCj3MAn
	/wHn36H0b3tvIEjmmipVhvXwtX5jYYZ68IUtkZ8kh9BzBV1d0SN88qHAV1E+f7U0tsDg6WQDG2xws
	/wtaV205b0K+S3rMfKiwjPB364UlCTyuYr0/FcWfCGDKIovICSzuVU0TgTTdJi4GvhlakjaS68buf
	84GxTnYOsDxjyxVqecLwBwQAWMfPiZW6QBcd5K24oUyfU2DugcvbVNlrKgt5BXmfZr8UC2qaevLcq
	f0fKraRuHrhG7Q6oDpP/106RrOEBLUT4IaAiMb4PLgjQhwZ2NJNeHCiFiC+/oUaJjf/NLyOiCn8ma
	qZgF25wA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYi5y-0000000BFqj-0RbA;
	Wed, 02 Dec 2026 11:01:54 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYi5w-0000000BFqa-2dvA
	for linux-amlogic@lists.infradead.org;
	Wed, 02 Dec 2026 11:01:52 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id E693C6274C;
	Wed,  2 Dec 2026 11:01:51 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 794E21F000C1;
	Wed,  2 Dec 2026 11:01:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796209311;
	bh=+5jbzfr4R/0Cw4hJqVJSM2o/OC81uPGC71qW4+ozZA8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ajvkEFeeeVoaZNN711CpxoQZuvaLgvC5KPmP6MNO8ENV4yjuGnIXJoe3uwogPj1Sl
	 YugOUJB4LPdBR2LIg4G7eSHnZNbJgr+YArFghpA6piGiF1Ui94dB01rdgrcHitMtKB
	 5MJHSlSfyRt4tFvZIAaei99I35SEbdQcbxzkjHwJ3zzlmumWece75g1vbL3ImlZUD2
	 Hfr7CeDD/m7KkdWBKhQcNM0iCkMFE3vu3XPy6dlRaGdbvrWOIPqzj4nvkc2KKNQeLw
	 bICWZvBCVZFRArDDkn2r2fHGk1JpHYTT8lSAQ0Ejr4ySUXJd0Lb4M9aIKPT94c/6X/
	 qiPJ3UO4LEd4w==
Message-ID: <sashiko-outbox-245550@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v15 17/35] crypto: amlogic - Add support for A1-series
To: "Jose Nieto" <jnieto.alaber@gmail.com>, "Corentin Labbe" <clabbe@baylibre.com>, "Herbert
 Xu" <herbert@gondor.apana.org.au>, "David S . Miller" <davem@davemloft.net>
Cc: linux-crypto@vger.kernel.org, linux-amlogic@lists.infradead.org, devicetree@vger.kernel.org, "Neil
 Armstrong" <neil.armstrong@linaro.org>, "Kevin Hilman" <khilman@baylibre.com>, "Jerome
 Brunet" <jbrunet@baylibre.com>, "Martin Blumenstingl" <martin.blumenstingl@googlemail.com>, "Rob
 Herring" <robh@kernel.org>, "Krzysztof Kozlowski" <krzk+dt@kernel.org>, "Conor
 Dooley" <conor+dt@kernel.org>, "Alexey Romanov" <romanov.alexey2000@gmail.com>
In-Reply-To: <20261202100714.115460-18-jnieto.alaber@gmail.com>
References: <20261202100714.115460-1-jnieto.alaber@gmail.com>
 <20261202100714.115460-18-jnieto.alaber@gmail.com>
Date: Wed, 02 Dec 2026 11:01:50 +0000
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
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW0hpZ2hdIGNyeXB0bzogYW1sb2dpYyAt
IDAtbGVuZ3RoIFNIQSBETUEgZGVzY3JpcHRvciBvbiBwYXJ0aWFsIHVwZGF0ZQotLQoKY29tbWl0
IGJlNjZlMWU5Y2U5NTFkNTVjYmMzNWJiNWVlNjU0MGRlZDg1NmVmMGYKQXV0aG9yOiBBbGV4ZXkg
Um9tYW5vdiA8cm9tYW5vdi5hbGV4ZXkyMDAwQGdtYWlsLmNvbT4KCmNyeXB0bzogYW1sb2dpYyAt
IEFkZCBzdXBwb3J0IGZvciBBMS1zZXJpZXMKClRoaXMgY29tbWl0IGFkZHMgcGxhdGZvcm0gZGF0
YSBhbmQgZGV2aWNlIHRyZWUgY29tcGF0aWJsZSBzdHJpbmdzIGZvciB0aGUKQW1sb2dpYyBBMSBh
bmQgUzQgY3J5cHRvIGVuZ2luZXMsIHdpdGggaGFyZHdhcmUgaGFzaGVyIHN1cHBvcnQgZW5hYmxl
ZC4KCj4gZGlmZiAtLWdpdCBhL2RyaXZlcnMvY3J5cHRvL2FtbG9naWMvYW1sb2dpYy1neGwtY29y
ZS5jIGIvZHJpdmVycy9jcnlwdG8vYW1sb2dpYy9hbWxvZ2ljLWd4bC1jb3JlLmMKPiBpbmRleCAw
OGQ4OWRiMTQ3ODhhLi4zYTZiYWMxMGJiMDRiIDEwMDY0NAo+IC0tLSBhL2RyaXZlcnMvY3J5cHRv
L2FtbG9naWMvYW1sb2dpYy1neGwtY29yZS5jCj4gKysrIGIvZHJpdmVycy9jcnlwdG8vYW1sb2dp
Yy9hbWxvZ2ljLWd4bC1jb3JlLmMKPiBAQCAtMjk4LDYgKzI5OCwxNCBAQCBzdGF0aWMgY29uc3Qg
c3RydWN0IG1lc29uX3BkYXRhIG1lc29uX2F4Z19wZGF0YSA9IHsKPiAgCS5zdXBwb3J0XzE5MmJp
dF9rZXkgPSB0cnVlLAo+ICB9Owo+ICAKPiArc3RhdGljIGNvbnN0IHN0cnVjdCBtZXNvbl9wZGF0
YSBtZXNvbl9hMV9wZGF0YSA9IHsKPiArCS5kZXNjc19yZWcgPSAweDAsCj4gKwkuc3RhdHVzX3Jl
ZyA9IDB4OCwKPiArCS5zZXR1cF9kZXNjX2NudCA9IDEsCj4gKwkuaGFzaGVyX3N1cHBvcnRlZCA9
IHRydWUsCj4gKwkuc3VwcG9ydF8xOTJiaXRfa2V5ID0gZmFsc2UsCj4gK307CgpbU2V2ZXJpdHk6
IEhpZ2hdCldpdGggaGFzaGVyX3N1cHBvcnRlZCBlbmFibGVkIGhlcmUsIGNhbiBhIG5vbi1maW5h
bCBTSEEgdXBkYXRlIHJlcXVlc3QKd2l0aCBhIHRyYWlsaW5nIHBhcnRpYWwgYmxvY2sga2ljayBh
IDAtbGVuZ3RoIERNQSBkZXNjcmlwdG9yIHJlYWRpbmcgZnJvbQpwaHlzaWNhbCBhZGRyZXNzIDB4
MCBpbiBtZXNvbl9oYXNoZXJfZG9fb25lX3JlcXVlc3QoKT8KCkZvciBleGFtcGxlLCB3aGVuIGFu
IHVwZGF0ZSByZXF1ZXN0IHBhc3NlcyA3NCBieXRlcyAob25lIDY0LWJ5dGUgYmxvY2sKcGx1cyAx
MCB0cmFpbGluZyBieXRlcyksIHRoZSBmaXJzdCBsb29wIGl0ZXJhdGlvbiBxdWV1ZXMgdGhlIDY0
LWJ5dGUgZGF0YQpkZXNjcmlwdG9yIChpbmNyZW1lbnRpbmcgY3R4LnRsb2Zmc2V0KSB3aXRob3V0
IGtpY2tpbmcgaGFyZHdhcmUgYmVjYXVzZQpjdHgubmJ5dGVzIGlzIHN0aWxsIDEwLiAgT24gdGhl
IHNlY29uZCBpdGVyYXRpb24sIHRoZSByZW1haW5pbmcgMTAgYnl0ZXMKYXJlIGNvcGllZCBpbnRv
IHJjdHgtPnBhcnRpYWwsIGxlYXZpbmcgY3R4Lm5ieXRlcyA9IDAsIGN0eC50b2RvID0gMCwgYW5k
CmN0eC5zcmNfYWRkciA9IDA6Cgpkcml2ZXJzL2NyeXB0by9hbWxvZ2ljL2FtbG9naWMtZ3hsLWhh
c2hlci5jOm1lc29uX2hhc2hlcl9kb19vbmVfcmVxdWVzdCgpIHsKCS4uLgoJCX0gZWxzZSBpZiAo
bGVuICYmIGxlbiA8IGJsb2Nrc2l6ZSkgewoJCQltZW1jcHkocmN0eC0+cGFydGlhbCwgc2dfdmly
dChjdHguc3JjX3NnKSArIGN0eC5zcmNfb2Zmc2V0LCBsZW4pOwoKCQkJcmN0eC0+cGFydGlhbF9z
aXplID0gbGVuOwoJCQljdHgubmJ5dGVzIC09IGxlbjsKCQkJY3R4LnNyY19vZmZzZXQgKz0gbGVu
OwoJCX0KCS4uLgoJCWlmICghY3R4LnRvZG8gJiYgY3R4Lm5ieXRlcykKCQkJY29udGludWU7CgoJ
CWlmICghY3R4LnRvZG8gJiYgIXJjdHgtPmZpbmFsX3JlcSAmJiAhY3R4LnRsb2Zmc2V0KQoJCQlj
b250aW51ZTsKCgkJaWYgKG1lc29uX3NldHVwX2RhdGFfZGVzY3MoJmN0eCkpIHsKCQkJcmV0ID0g
bWVzb25fa2lja19oYXJkd2FyZSgmY3R4KTsKCS4uLgp9CgpCZWNhdXNlIGN0eC50bG9mZnNldCBp
cyBub24temVybywgbmVpdGhlciBjb250aW51ZSBicmFuY2ggaXMgdGFrZW4sIGFuZAptZXNvbl9z
ZXR1cF9kYXRhX2Rlc2NzKCkgYXBwZW5kcyBhbiBleHRyYSBkZXNjcmlwdG9yIHdpdGggbGVuZ3Ro
IDAsCnRfc3JjID0gMCwgYW5kIERFU0NfTEFTVCBiZWZvcmUga2lja2luZyB0aGUgaGFyZHdhcmUs
IGNvcnJ1cHRpbmcgdGhlIFNIQQpzdGF0ZSBvciBjYXVzaW5nIGEgRE1BIGVycm9yLiAgVGhlIHNh
bWUgaGFwcGVucyBvbiBhIHN1YnNlcXVlbnQgc21hbGwKdXBkYXRlIGFmdGVyIGhhcmR3YXJlIGhh
cyBhbHJlYWR5IHJ1biBvbmNlIChyY3R4LT5iZWdpbl9yZXEgaXMgZmFsc2UpLApiZWNhdXNlIG1l
c29uX3NldHVwX3N0YXRlX2Rlc2NzKCkgc2V0cyBjdHgudGxvZmZzZXQgPSBzZXR1cF9kZXNjX2Nu
dApiZWZvcmUgY2hlY2tpbmcgd2hldGhlciBhIGZ1bGwgYmxvY2sgaXMgcmVhZHkgdG8gYmUgcHJv
Y2Vzc2VkLgoKLS0gClNhc2hpa28gQUkgcmV2aWV3IMK3IGh0dHBzOi8vc2FzaGlrby5kZXYvIy9w
YXRjaHNldC8yMDI2MTIwMjEwMDcxNC4xMTU0NjAtMS1qbmlldG8uYWxhYmVyQGdtYWlsLmNvbT9w
YXJ0PTE3CgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwps
aW51eC1hbWxvZ2ljIG1haWxpbmcgbGlzdApsaW51eC1hbWxvZ2ljQGxpc3RzLmluZnJhZGVhZC5v
cmcKaHR0cDovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1hbWxv
Z2ljCg==
