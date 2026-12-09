Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF1A7606A32D
	for <linux-amlogic@archiver.kernel.org>; Wed,  9 Dec 2026 06:43:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=1ZrGhEo0;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZehuPcB5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=wEXrl7nBxANuO70BHboTfLU+D4Z0jQgnPGqaXe7pSaE=; b=1ZrGhEo0GTKukO4STZYsy6/nQ9
	hu/Jl2JwoNl3NnhkRzkOefrF7cHVdXEMTpfD36vz4wsxdxBvPrpUlDmA68V7xHXkhjyNM9wr+RwEW
	SrVTO6FdL54hP4zXhHuvh6HPdXPTjqz+HvKhJAFQqX3PyB+JaicXnIIppBK9XFMjgSr9utl82AMZS
	skNszAHTR0mL82Hkw4FaLWlRbHzqYeMcnpR3t0wy5xFsfR8VBkFrIQfJfeSvY3+90z6TJXBT8g4rC
	RDbLF8OmqdopAiA9+t8SuOpN21ttUB2K3uKZmeiesCEb1kl4och9GJVoxWpu/uvTD8m145cQKNRGv
	1mrSXcFA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbBOW-0000000Azyf-2y26;
	Wed, 09 Dec 2026 06:43:16 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbBOI-0000000Azxq-1U6H
	for linux-amlogic@lists.infradead.org;
	Wed, 09 Dec 2026 06:43:03 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 7DADA6184C;
	Wed,  9 Dec 2026 06:43:01 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EEA3B1F0092B;
	Wed,  9 Dec 2026 06:43:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796798581;
	bh=+r9P9O1DuVIfYgJ3tWuInpFLUWL5QirqvDcDxiA4QXk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ZehuPcB5xB0Yo1qAuUuNMUMaXsSkvWLQ4ufFXhZysi3IvBtQVHu3dPsw95rB0rdYz
	 yp4fxhcd6SeYKZo7bKbnA1aPrrLjQ3w8m7V/JWHoNVk4DxBiHxjZhfjBnKoHRtFIGj
	 oUA6bgL4EAKFp5ROZ2CnD5KX/Pwv8+nmsLO07GJEo/DklWeWo3BJEWGRxzu37dWNCC
	 TLmWRFeOtAC43s7FnSmgAoSc4VR7GUa0XCpay3hwiKC5V8O/DpipH1kaPBT6E2MqVW
	 y+t8L18lFSUfk2q8cJRqtVLSeJj7gh/p9H9hmmspWY14sbYdHMMxndn9QOBuDZeyoQ
	 xt/SklbJbkGow==
Message-ID: <sashiko-outbox-258151@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 1/3] dt-bindings: thermal: amlogic: Add compatible
 string for C3
To: "Xianwei Zhao" <xianwei.zhao@amlogic.com>
Cc: linux-amlogic@lists.infradead.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, neil.armstrong@linaro.org
In-Reply-To: <20261209-c3-thermal-v3-1-cbf64958257c@amlogic.com>
References: <20261209-c3-thermal-v3-0-cbf64958257c@amlogic.com>
 <20261209-c3-thermal-v3-1-cbf64958257c@amlogic.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 06:42:59 +0000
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
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "linux-amlogic" <linux-amlogic-bounces@lists.infradead.org>
X-Spam-Status: No, score=-9.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MiBwb3RlbnRpYWwKaXNzdWVzIHRvIGNvbnNpZGVyOgotIFtNZWRpdW1dIGR0LWJpbmRpbmdzOiB0
aGVybWFsOiBhbWxvZ2ljOiBjMyB3cm9uZ2x5IHJlcXVpcmVzCiAgc2VjdXJlLW1vbml0b3IgaW4g
YWxsT2YKLSBbTWVkaXVtXSBkdC1iaW5kaW5nczogdGhlcm1hbDogYW1sb2dpYzogYzMgY2xvY2tz
IGFsbE9mIGZvcmJpZHMKICBDTEtJRF9TWVNfVFNfUExMCi0tCgpjb21taXQgYjU5Y2QyMDY3ZDU4
NTFlMzc0ZmZkZTcxMzUxOTEwMGNkOTM0N2E1OApBdXRob3I6IFhpYW53ZWkgWmhhbyA8eGlhbndl
aS56aGFvQGFtbG9naWMuY29tPgoKZHQtYmluZGluZ3M6IHRoZXJtYWw6IGFtbG9naWM6IEFkZCBj
b21wYXRpYmxlIHN0cmluZyBmb3IgQzMKClRoaXMgY29tbWl0IGFkZHMgdGhlIGFtbG9naWMsYzMt
Y3B1LXRoZXJtYWwgY29tcGF0aWJsZSBzdHJpbmcgdG8gdGhlCkFtbG9naWMgdGhlcm1hbCBiaW5k
aW5nIHNjaGVtYS4KCj4gZGlmZiAtLWdpdCBhL0RvY3VtZW50YXRpb24vZGV2aWNldHJlZS9iaW5k
aW5ncy90aGVybWFsL2FtbG9naWMsdGhlcm1hbC55YW1sIGIvRG9jdW1lbnRhdGlvbi9kZXZpY2V0
cmVlL2JpbmRpbmdzL3RoZXJtYWwvYW1sb2dpYyx0aGVybWFsLnlhbWwKPiBpbmRleCBlNzJjYjM5
YWM2MzVkLi5lYzlmYzAzOTlkNGMzIDEwMDY0NAo+IC0tLSBhL0RvY3VtZW50YXRpb24vZGV2aWNl
dHJlZS9iaW5kaW5ncy90aGVybWFsL2FtbG9naWMsdGhlcm1hbC55YW1sCj4gKysrIGIvRG9jdW1l
bnRhdGlvbi9kZXZpY2V0cmVlL2JpbmRpbmdzL3RoZXJtYWwvYW1sb2dpYyx0aGVybWFsLnlhbWwK
PiBAQCAtMjQsNiArMjQsNyBAQCBwcm9wZXJ0aWVzOgo+ICAgICAgICAtIGVudW06Cj4gICAgICAg
ICAgICAtIGFtbG9naWMsYTEtY3B1LXRoZXJtYWwKPiAgICAgICAgICAgIC0gYW1sb2dpYyx0Ny10
aGVybWFsCj4gKyAgICAgICAgICAtIGFtbG9naWMsYzMtY3B1LXRoZXJtYWwKCltTZXZlcml0eTog
TWVkaXVtXQpTaG91bGQgYW1sb2dpYyxjMy1jcHUtdGhlcm1hbCBhbHNvIGJlIGFkZGVkIHRvIHRo
ZSBmaXJzdCBhbGxPZiBydWxlPwoKUmlnaHQgbm93IG9ubHkgYW1sb2dpYyxhMS1jcHUtdGhlcm1h
bCBhbmQgYW1sb2dpYyxnMTJhLXRoZXJtYWwgbWF0Y2ggdGhlCnRoZW4gYnJhbmNoIHJlcXVpcmlu
ZyBhbWxvZ2ljLGFvLXNlY3VyZSwgc28gYW1sb2dpYyxjMy1jcHUtdGhlcm1hbCBmYWxscwppbnRv
IHRoZSBlbHNlIGJyYW5jaCByZXF1aXJpbmcgYW1sb2dpYyxzZWN1cmUtbW9uaXRvci4gIFNpbmNl
IEMzIHVzZXMgdGhlCnNlY19hbyBzeXNjb24gdmlhIGFtbG9naWMsYW8tc2VjdXJlLCBkdGJzX2No
ZWNrIGZhaWxzIG9uIHRoZSBDMyBub2RlLgoKW1NldmVyaXR5OiBNZWRpdW1dCkRvZXMgYW1sb2dp
YyxjMy1jcHUtdGhlcm1hbCBhbHNvIG5lZWQgdG8gYmUgaW5jbHVkZWQgaW4gdGhlIHNlY29uZCBh
bGxPZgpydWxlIHRvIGFsbG93IHR3byBjbG9ja3MgYW5kIGNsb2NrLW5hbWVzPwoKSW4gZHJpdmVy
cy9jbGsvbWVzb24vYzMtcGVyaXBoZXJhbHMuYywgQzMgcmVnaXN0ZXJzIGJvdGggdGhlIGZ1bmN0
aW9uYWwKY2xvY2sgYzNfdHMgKENMS0lEX1RTKSBhbmQgYSBidXMgZ2F0ZSBjbG9jayBjM19zeXNf
dHNfcGxsCihDTEtJRF9TWVNfVFNfUExMKSB3aXRoIGZsYWdzIHNldCB0byAwLiAgTGVhdmluZyBh
bWxvZ2ljLGMzLWNwdS10aGVybWFsCmluIHRoZSBlbHNlIGJyYW5jaCBlbmZvcmNlcyBjbG9ja3Mg
bWF4SXRlbXM6IDEgYW5kIGNsb2NrLW5hbWVzOiBmYWxzZS4KCldpdGhvdXQgQ0xLSURfU1lTX1RT
X1BMTCBjbGFpbWVkIGJ5IHRoZSBEVCBub2RlLCBjbGtfZGlzYWJsZV91bnVzZWQoKQp3aWxsIGdh
dGUgb2ZmIHJlZ2lzdGVyIGFjY2VzcyB0byB0aGUgdGhlcm1hbCBzZW5zb3IsIHRoZSBzYW1lIGlz
c3VlCmFkZHJlc3NlZCBmb3IgVDcgaW4gODE5NWI5NDU3OTRjICgiZHQtYmluZGluZ3M6IHRoZXJt
YWw6IGFtbG9naWM6CmRlc2NyaWJlIGJ1cyBjbG9jayBmb3IgdDctdGhlcm1hbCIpLgoKLS0gClNh
c2hpa28gQUkgcmV2aWV3IMK3IGh0dHBzOi8vc2FzaGlrby5kZXYvIy9wYXRjaHNldC8yMDI2MTIw
OS1jMy10aGVybWFsLXYzLTAtY2JmNjQ5NTgyNTdjQGFtbG9naWMuY29tP3BhcnQ9MQoKX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KbGludXgtYW1sb2dpYyBt
YWlsaW5nIGxpc3QKbGludXgtYW1sb2dpY0BsaXN0cy5pbmZyYWRlYWQub3JnCmh0dHA6Ly9saXN0
cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtYW1sb2dpYwo=
