Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2AAC606A337
	for <linux-amlogic@archiver.kernel.org>; Wed, 16 Dec 2026 16:19:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=mROOkAVB;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J9BYxoIU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=WLscuYvcf/bS2lpnQthaWscoloA2C6dQEevYisn5vLI=; b=mROOkAVB93wvtIJ/WgfTMW1x7s
	0UrAeveH3wVDGaCjKTG1nD0eWyB+E8L2259OABPfkjN5mfLACqNf2S0H8O60myASoysVSafYQaRTO
	q4K5cBI15LRlvFRwp2QbbxY5Fc7E84/opNNc0hIDgAM3FwyDigtYdgwvIgUlU5o6OwVyeD3r0+tr2
	xYd7U9HzvXTvMMC21jwndh3w/Xq9nr8xovnzDfbTPHVroJ922M9V+HNkcBNOjTkdO2XGK6WwHFvUZ
	laMzBjoXoNoqZrdnt/DStq+j61Ilt0q8iRToTn4HLyELa+p9JOIW1ttxCaQn1REtlYOnpNCY0b7T8
	FQTtxrHA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdrir-0000000EMKp-3OQr;
	Wed, 16 Dec 2026 16:19:21 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdril-0000000EMGm-3ewu
	for linux-amlogic@lists.infradead.org;
	Wed, 16 Dec 2026 16:19:16 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 548F362C66;
	Wed, 16 Dec 2026 16:19:15 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E067E1F01562;
	Wed, 16 Dec 2026 16:19:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797437955;
	bh=EtrfRgXHRoC9fKsfXOCNmkLzGfG7zhhagJkPoxNMfoU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=J9BYxoIU9Z4IDYwaXDFn2JbuxECbEI9L/mxoeXxyszKOAm0QU70LbEbsaMLuxqYsL
	 tr9X2DY8L7WhEy8v032qMgNvOmnW4Iwc/BZVTXOInawaJ8/24ER15a42hL0GM5zIDy
	 pIvq7PuLSkrWPq6KPCvWMoFSqpWtpMqbL4WX8yWllHim4BA6sHBVykf1PFz5Bz60H7
	 smmvOJMjmAsn+VTCauSobyCZxgYw60boeLmp4WHds/J5oGT65PhwV/3aRVMPDoCUjN
	 CoQjPVKUHqNKQWi6SI7N2E4iIjToWQHoxZR/hSYXMwK0PKfxj6zfeev5RMNspzlU2a
	 t6fThd25G3ROg==
Message-ID: <sashiko-outbox-273449@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/3] dt-bindings: soc: amlogic: clk-measure: add the T7
 bus clock
To: "Lucas Tanure" <tanure@linux.com>
Cc: devicetree@vger.kernel.org, linux-amlogic@lists.infradead.org, robh@kernel.org, conor+dt@kernel.org, neil.armstrong@linaro.org
In-Reply-To: <20261216161258.1715473-2-tanure@linux.com>
References: <20261216161258.1715473-1-tanure@linux.com>
 <20261216161258.1715473-2-tanure@linux.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 16:19:14 +0000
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
X-Spam-Status: No, score=-10.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW0xvd10gZHQtYmluZGluZ3M6IHNvYzog
YW1sb2dpYzogb3Zlci1yZXN0cmljdGl2ZSBjbG9ja3M6IGZhbHNlIG9uCiAgbm9uLVQ3IFNvQ3MK
LS0KCmNvbW1pdCBjODM1YjdiYjQ0NjI1NzJmZTgwZTczYzcxNjhlNWE2NzAxMTI3YzM5CkF1dGhv
cjogTHVjYXMgVGFudXJlIDx0YW51cmVAbGludXguY29tPgoKZHQtYmluZGluZ3M6IHNvYzogYW1s
b2dpYzogY2xrLW1lYXN1cmU6IGFkZCB0aGUgVDcgYnVzIGNsb2NrCgpUaGlzIGNvbW1pdCBhZGRz
IGFuIG9wdGlvbmFsIGNsb2NrcyBwcm9wZXJ0eSBmb3IgdGhlIGNsb2NrIG1lYXN1cmVyIGJ1cwpj
bG9jayBhbmQgZGlzYWxsb3dzIGl0IGZvciBhbGwgY29tcGF0aWJsZXMgb3RoZXIgdGhhbgphbWxv
Z2ljLHQ3LWNsay1tZWFzdXJlLgoKPiBkaWZmIC0tZ2l0IGEvRG9jdW1lbnRhdGlvbi9kZXZpY2V0
cmVlL2JpbmRpbmdzL3NvYy9hbWxvZ2ljL2FtbG9naWMsbWVzb24tZ3gtY2xrLW1lYXN1cmUueWFt
bCBiL0RvY3VtZW50YXRpb24vZGV2aWNldHJlZS9iaW5kaW5ncy9zb2MvYW1sb2dpYy9hbWxvZ2lj
LG1lc29uLWd4LWNsay1tZWFzdXJlLnlhbWwKPiBpbmRleCAxNjg5M2Y0Mjc1MzI4Li5iZTU5NTVl
MTQ1NTkyIDEwMDY0NAo+IC0tLSBhL0RvY3VtZW50YXRpb24vZGV2aWNldHJlZS9iaW5kaW5ncy9z
b2MvYW1sb2dpYy9hbWxvZ2ljLG1lc29uLWd4LWNsay1tZWFzdXJlLnlhbWwKPiArKysgYi9Eb2N1
bWVudGF0aW9uL2RldmljZXRyZWUvYmluZGluZ3Mvc29jL2FtbG9naWMvYW1sb2dpYyxtZXNvbi1n
eC1jbGstbWVhc3VyZS55YW1sCj4gQEAgLTM2LDEwICszNiwyNSBAQCBwcm9wZXJ0aWVzOgo+ICAg
IHJlZzoKPiAgICAgIG1heEl0ZW1zOiAxCj4gCj4gKyAgY2xvY2tzOgo+ICsgICAgaXRlbXM6Cj4g
KyAgICAgIC0gZGVzY3JpcHRpb246IGJ1cyBjbG9jayBvZiB0aGUgbWVhc3VyZXIgcmVnaXN0ZXJz
Cj4gKwo+ICByZXF1aXJlZDoKPiAgICAtIGNvbXBhdGlibGUKPiAgICAtIHJlZwo+IAo+ICthbGxP
ZjoKPiArICAtIGlmOgo+ICsgICAgICBwcm9wZXJ0aWVzOgo+ICsgICAgICAgIGNvbXBhdGlibGU6
Cj4gKyAgICAgICAgICBub3Q6Cj4gKyAgICAgICAgICAgIGNvbnRhaW5zOgo+ICsgICAgICAgICAg
ICAgIGNvbnN0OiBhbWxvZ2ljLHQ3LWNsay1tZWFzdXJlCj4gKyAgICB0aGVuOgo+ICsgICAgICBw
cm9wZXJ0aWVzOgo+ICsgICAgICAgIGNsb2NrczogZmFsc2UKCltTZXZlcml0eTogTG93XQpTaG91
bGQgY2xvY2tzIHJlYWxseSBiZSBmb3JiaWRkZW4gb24gYWxsIG5vbi1UNyBjb21wYXRpYmxlcz8g
IEZpdmUgb3RoZXIKU29DcyBhbHJlYWR5IGxpc3RlZCBpbiB0aGlzIGJpbmRpbmcgZGVmaW5lIGFu
ZCBleHBvcnQgdGhlIHNhbWUgbWVhc3VyZXIKYnVzIGNsb2NrIGdhdGUgaW4gZHJpdmVycy9jbGsv
bWVzb24vOiBTNyAoczdfc3lzX21zciksIEMzIChjM19zeXNfbXNyX2NsayksCkE5IChhOV9zeXNf
bXNyKSwgQTEgKGExX21zciksIGFuZCBTNCAoczRfbXNyX2NsaykuCgpTNywgQzMsIGFuZCBBOSBy
ZWdpc3RlciB0aGVzZSBnYXRlcyB3aXRoIGZsYWdzIDAsIHNvIHRoZXkgYXJlIHN1YmplY3QgdG8K
dGhlIHNhbWUgbGF0ZS1ib290IHVudXNlZC1jbG9jayBkaXNhYmxlbWVudCBhcyBUNyB1bmxlc3Mg
dGhlaXIgRFQgbm9kZXMKY2FuIHJlZmVyZW5jZSB0aGUgY2xvY2ssIHdoaWxlIEExIGFuZCBTNCBj
dXJyZW50bHkgbWFzayBpdCB3aXRoCkNMS19JR05PUkVfVU5VU0VELgoKRm9yYmlkZGluZyBjbG9j
a3Mgb24gZXZlcnkgbm9uLVQ3IGNvbXBhdGlibGUgYmxvY2tzIGRlc2NyaWJpbmcgdGhlc2UKZXhp
c3RpbmcgZ2F0ZXMgaW4gRFRTIGFuZCBjb250cmFkaWN0cyB0aGUgY29tbWl0IG1lc3NhZ2UgY2xh
aW0gdGhhdCBvbmx5ClQ3IGlzIGtub3duIHRvIGhhdmUgdGhpcyBnYXRlLiAgRHJvcHBpbmcgdGhl
IFQ3LW9ubHkgYWxsT2YgcmVzdHJpY3Rpb24KKG9yIGFsbG93aW5nIGNsb2NrcyBvbiB0aGUgU29D
cyB0aGF0IGhhdmUgdGhlIGdhdGUpIGFuZCB1cGRhdGluZyB0aGUKY29tbWl0IG1lc3NhZ2Ugd291
bGQgYXZvaWQgdGhhdC4KCi0tIApTYXNoaWtvIEFJIHJldmlldyDCtyBodHRwczovL3Nhc2hpa28u
ZGV2LyMvcGF0Y2hzZXQvMjAyNjEyMTYxNjEyNTguMTcxNTQ3My0xLXRhbnVyZUBsaW51eC5jb20/
cGFydD0xCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwps
aW51eC1hbWxvZ2ljIG1haWxpbmcgbGlzdApsaW51eC1hbWxvZ2ljQGxpc3RzLmluZnJhZGVhZC5v
cmcKaHR0cDovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1hbWxv
Z2ljCg==
