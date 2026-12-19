Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2105606A32F
	for <linux-amlogic@archiver.kernel.org>; Sat, 19 Dec 2026 11:12:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=edwldxuY;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=asH8ZPR/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=h3OXZjvrn5vefXgdfoGRtH8mDzO47octwyJTIIyC3KE=; b=edwldxuYnBcOvukG6AhwsNSSRK
	f1tOXGmHVezxkoFoPb9E4EBNrE9nNkf/nCF1lAEmJ6fcrgXIg8+P36gA1I9qB6jTQv0qQI/mpXZkA
	lP4mlib6OQNUspfsFoUVvVe+k/XCgmXMWS+5ZkSfDQqPGdyX1+8oVu0belX1xJ16plyeSEZ3fPi+q
	yaETd6XMxTDGXn1KlVCAgPXt8HrgFNMnOXtfSYul5Hg+40dCPlgo7ocqpldgzH4iW8z5LuSqjI21s
	+KRC99lbWAnMwylU4mwg+RX52IvrJ0LQeyeADCTcwkcoCJPW+MlQwbvdkQRHHZjdtIaxPf9ZzrUA+
	4HiEmGVA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xesMd-00000004edS-3B0M;
	Sat, 19 Dec 2026 11:12:35 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xesMc-00000004edI-1Prs
	for linux-amlogic@lists.infradead.org;
	Sat, 19 Dec 2026 11:12:34 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 78826605DA;
	Sat, 19 Dec 2026 11:12:33 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E41601F000D9;
	Sat, 19 Dec 2026 11:12:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797678753;
	bh=vrpRo2gMy7f/biOOW63c8FSMYJaUCZtgWxq4rfgQy2k=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=asH8ZPR/q1H53pc2dqkFqJOylKaBW2CAL5BH0KEX/+yzPAsWYjzPKIRIOx7IlLd5g
	 29YMMUtUp8xkgCw7B8EwtlKgsGQmcF7n11HFBcy6OY5trUT+qP80stZGTbHUpjNGJv
	 vUcDNZ0q8b6C9ps6TDbOsXopv7aU6hqs+GUCkW95NemCQ4QlCGS59eVRSTGOQCOwll
	 97NnqTpCm821oqIs/3Md00OmDVRD2VEf73OQgayEsW4qTDvusYocwbTm1okNlQ7z20
	 p56eEpxe5VS7awd5ew16p+ZP8sWtE8N6n+bt63H6sdluvcr8s0LHh8pcKDtzo5uJcw
	 f0RTvnPRbyS5A==
Message-ID: <sashiko-outbox-279377@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] dt-bindings: power: amlogic,meson-sec-pwrc: Add SC2
To: "Mayank Raut" <msingh2127@gmail.com>
Cc: devicetree@vger.kernel.org, linux-amlogic@lists.infradead.org, robh@kernel.org, conor+dt@kernel.org, neil.armstrong@linaro.org
In-Reply-To: <20261219-sc2-pmdomain-v1-1-2f7aaddbde47@gmail.com>
References: <20261219-sc2-pmdomain-v1-0-2f7aaddbde47@gmail.com>
 <20261219-sc2-pmdomain-v1-1-2f7aaddbde47@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 19 Dec 2026 11:12:32 +0000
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
X-Spam-Status: No, score=-10.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MiBwb3RlbnRpYWwKaXNzdWVzIHRvIGNvbnNpZGVyOgotIFtMb3ddIGR0LWJpbmRpbmdzOiBwb3dl
cjogc2MyIGNvbXBhdGlibGUgbWlzbWF0Y2hlcyBoZWFkZXIgbmFtZSBhbmQKICBjb252ZW50aW9u
Ci0gW0xvd10gZHQtYmluZGluZ3M6IHBvd2VyOiBzYzIgaGVhZGVyIHVzZXMgZGlzYWxsb3dlZCBH
UEwtMi4wKyBTUERYCiAgbGljZW5zZSB0YWcKLS0KCmNvbW1pdCAwM2VlYWI0ZTM3NDdkM2I4OTUy
NDg4ZGZjNmVjZmNiMTE3YTZlNjNjCkF1dGhvcjogTWF5YW5rIFJhdXQgPG1zaW5naDIxMjdAZ21h
aWwuY29tPgoKZHQtYmluZGluZ3M6IHBvd2VyOiBhbWxvZ2ljLG1lc29uLXNlYy1wd3JjOiBBZGQg
U0MyCgpUaGlzIGNvbW1pdCBhZGRzIHRoZSBjb21wYXRpYmxlIHN0cmluZyBhbmQgcG93ZXIgZG9t
YWluIGluZGV4IGhlYWRlciBmb3IKdGhlIEFtbG9naWMgU0MyIChTOTA1WDQpIHNlY3VyZSBwb3dl
ciBjb250cm9sbGVyLgoKPiBkaWZmIC0tZ2l0IGEvRG9jdW1lbnRhdGlvbi9kZXZpY2V0cmVlL2Jp
bmRpbmdzL3Bvd2VyL2FtbG9naWMsbWVzb24tc2VjLXB3cmMueWFtbCBiL0RvY3VtZW50YXRpb24v
ZGV2aWNldHJlZS9iaW5kaW5ncy9wb3dlci9hbWxvZ2ljLG1lc29uLXNlYy1wd3JjLnlhbWwKPiBp
bmRleCBlNjA4YTBjNzU5NjE1Li5hMjg5ZGJmNjgwMzQ3IDEwMDY0NAo+IC0tLSBhL0RvY3VtZW50
YXRpb24vZGV2aWNldHJlZS9iaW5kaW5ncy9wb3dlci9hbWxvZ2ljLG1lc29uLXNlYy1wd3JjLnlh
bWwKPiArKysgYi9Eb2N1bWVudGF0aW9uL2RldmljZXRyZWUvYmluZGluZ3MvcG93ZXIvYW1sb2dp
YyxtZXNvbi1zZWMtcHdyYy55YW1sCj4gQEAgLTIwLDYgKzIwLDcgQEAgcHJvcGVydGllczoKPiAg
ICAgIGVudW06Cj4gICAgICAgIC0gYW1sb2dpYyxtZXNvbi1hMS1wd3JjCj4gICAgICAgIC0gYW1s
b2dpYyxtZXNvbi1zNC1wd3JjCj4gKyAgICAgIC0gYW1sb2dpYyxtZXNvbi1zYzItcHdyYwo+ICAg
ICAgICAtIGFtbG9naWMsYTQtcHdyYwo+ICAgICAgICAtIGFtbG9naWMsYTUtcHdyYwo+ICAgICAg
ICAtIGFtbG9naWMsYTktcHdyYwoKW1NldmVyaXR5OiBMb3ddClNob3VsZCB0aGlzIGNvbXBhdGli
bGUgYmUgYW1sb2dpYyxzYzItcHdyYyBpbnN0ZWFkIG9mCmFtbG9naWMsbWVzb24tc2MyLXB3cmM/
CgpUaGUgbmV3IGhlYWRlciBpcyBuYW1lZCBhbWxvZ2ljLHNjMi1wd3JjLmggd2l0aG91dCB0aGUg
bWVzb24tIHByZWZpeCwgYW5kCmFsbCByZWNlbnQgQW1sb2dpYyBTb0NzIGluIHRoaXMgYmluZGlu
ZyAoYTQsIGE1LCBhOSwgYzMsIHQ3LCBzNiwgczcsIHM3ZCkKZHJvcCB0aGUgbGVnYWN5IHByZWZp
eCB0byBtYXRjaCB0aGVpciBoZWFkZXIgbmFtZS4gIEFsaWduaW5nIHRoZW0gbm93CmF2b2lkcyBh
IHBlcm1hbmVudCBEVCBBQkkgbmFtaW5nIG1pc21hdGNoIG9uY2UgbWVyZ2VkLgoKPiBkaWZmIC0t
Z2l0IGEvaW5jbHVkZS9kdC1iaW5kaW5ncy9wb3dlci9hbWxvZ2ljLHNjMi1wd3JjLmggYi9pbmNs
dWRlL2R0LWJpbmRpbmdzL3Bvd2VyL2FtbG9naWMsc2MyLXB3cmMuaAo+IG5ldyBmaWxlIG1vZGUg
MTAwNjQ0Cj4gaW5kZXggMDAwMDAwMDAwMDAwMC4uYjk1ZTBiODNmNjNjOQo+IC0tLSAvZGV2L251
bGwKPiArKysgYi9pbmNsdWRlL2R0LWJpbmRpbmdzL3Bvd2VyL2FtbG9naWMsc2MyLXB3cmMuaAo+
IEBAIC0wLDAgKzEsMjEgQEAKPiArLyogU1BEWC1MaWNlbnNlLUlkZW50aWZpZXI6IChHUEwtMi4w
KyBPUiBNSVQpICovCgpbU2V2ZXJpdHk6IExvd10KQ2FuIHRoaXMgU1BEWCB0YWcgdXNlIEdQTC0y
LjAtb25seSBpbnN0ZWFkIG9mIEdQTC0yLjArPwoKc2NyaXB0cy9jaGVja3BhdGNoLnBsIGVtaXRz
IGFuIFNQRFhfTElDRU5TRV9UQUcgd2FybmluZyBmb3IgaGVhZGVycyB1bmRlcgppbmNsdWRlL2R0
LWJpbmRpbmdzLyB0aGF0IGRvIG5vdCBtYXRjaCAoR1BMLTIuMC1vbmx5IE9SIC4uLikuICBTaWJs
aW5nCkFtbG9naWMgcG93ZXIgaGVhZGVycyB1c2UgKEdQTC0yLjAtb25seSBPUiBNSVQpLCBhbmQg
RFQgYmluZGluZyBndWlkZWxpbmVzCnJlY29tbWVuZCAoR1BMLTIuMC1vbmx5IE9SIEJTRC0yLUNs
YXVzZSkuCgotLSAKU2FzaGlrbyBBSSByZXZpZXcgwrcgaHR0cHM6Ly9zYXNoaWtvLmRldi8jL3Bh
dGNoc2V0LzIwMjYxMjE5LXNjMi1wbWRvbWFpbi12MS0wLTJmN2FhZGRiZGU0N0BnbWFpbC5jb20/
cGFydD0xCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwps
aW51eC1hbWxvZ2ljIG1haWxpbmcgbGlzdApsaW51eC1hbWxvZ2ljQGxpc3RzLmluZnJhZGVhZC5v
cmcKaHR0cDovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1hbWxv
Z2ljCg==
