Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DF1F606A32E
	for <linux-amlogic@archiver.kernel.org>; Fri, 18 Dec 2026 02:30:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=NdxMrBuP;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hH1H26Fu
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=3wvSe9cQCqIU8guO2eE0daHl0nKzmQchTEuujjpLjdY=; b=NdxMrBuPGZhH3fhLO33ZofSdWv
	HHJxDH+Sq975BmREO5e9kaAPRYJecPUx60CKAYNhzBFzGgfgozmLZXEX4HY1KKpGZU+1ZH2g99uZG
	E+wBPfvabf2heUoz4rhrDr5ImAOcFVI4v8mXZY/jc4zntsQRmL2MskOcWCu3AHyUtjWYIUjNxECN3
	tDLQhrTUdicq5u5BegyZyqPT3SCjI6NYKGDIa+MeJLGEWu+yIWtW0pAnMMSASmPr8LIs3TARpaznF
	/9M8WMwGKknYpyQihGf9bKLnQApCWyazadkUsZ7dwqGAxIzZE3ahOLmGpPZndDDVgiGpOJSykfh8P
	0dzwG92w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeNjl-000000011Rq-08eq;
	Fri, 18 Dec 2026 02:30:25 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeNjk-000000011RY-0Rbb
	for linux-amlogic@lists.infradead.org;
	Fri, 18 Dec 2026 02:30:24 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 868E7403BC;
	Fri, 18 Dec 2026 02:30:23 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 32A5C1F000D9;
	Fri, 18 Dec 2026 02:30:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797561023;
	bh=2yAyjV4kzlP6B8YGAh4idXoIUtr5Hm7NsGet1AiJjt8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hH1H26Fu23G6cDHcWC8xgGzaGt5YJ+PWfxTpu4u4JgLj7YMvY2yxLAomGGEKNWAbB
	 Eyl5IQgnOfphGlVyARPjXpXskmYRtC9c4i7480hz4BNC/okn1YgZnVQYBsZ8orkiLQ
	 3h+6c0QB31LUYBm1sgBh6kczqNSvbMvpLYissF0URacqZ5kAdDIWT9DcVR2Wl7oKPI
	 gC3dmKONLBvhCG3L0B+40URu0aRglWiN2UdAesCASs2kBGgz7gkdSRlH8DW29RegPW
	 5cgKA9o08WIJOQRnODXl4F/Fk3EBbRmwloEFbRat39aLkt7Y1VemI+wX+X9o8Kd8wA
	 Mi9G0599ljsHA==
Message-ID: <sashiko-outbox-276574@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 1/2] dt-bindings: thermal: amlogic: Add A9 thermal
 bindings
To: "Xianwei Zhao" <xianwei.zhao@amlogic.com>
Cc: linux-amlogic@lists.infradead.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, neil.armstrong@linaro.org
In-Reply-To: <20261218-a9-thermal-v6-1-7e7896eff6c7@amlogic.com>
References: <20261218-a9-thermal-v6-0-7e7896eff6c7@amlogic.com>
 <20261218-a9-thermal-v6-1-7e7896eff6c7@amlogic.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 02:30:22 +0000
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
X-Spam-Status: No, score=-5.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW0xvd10gZHQtYmluZGluZ3M6IGNvbW1p
dCBzdWJqZWN0IHJlcGVhdHMgcmVkdW5kYW50IHdvcmQgYmluZGluZ3MKLS0KCmNvbW1pdCAzMjZh
NTE1NDAzODQ4MzdjNTBlMzdkYTM4ZWQyYTYyZTJhZDNhYjliCkF1dGhvcjogWGlhbndlaSBaaGFv
IDx4aWFud2VpLnpoYW9AYW1sb2dpYy5jb20+CgpkdC1iaW5kaW5nczogdGhlcm1hbDogYW1sb2dp
YzogQWRkIEE5IHRoZXJtYWwgYmluZGluZ3MKClRoaXMgY29tbWl0IGFkZHMgdGhlIGFtbG9naWMs
YTktdGhlcm1hbCBjb21wYXRpYmxlIHRvIHRoZSBBbWxvZ2ljIHRoZXJtYWwKRFQgYmluZGluZyBz
Y2hlbWEgYW5kIGVuYWJsZXMgdGhlIHR3by1jbG9jayByZXF1aXJlbWVudCBmb3IgaXQuCgo+IGR0
LWJpbmRpbmdzOiB0aGVybWFsOiBhbWxvZ2ljOiBBZGQgQTkgdGhlcm1hbCBiaW5kaW5ncwoKW1Nl
dmVyaXR5OiBMb3ddClRoZSBkdC1iaW5kaW5nczogcHJlZml4IGFscmVhZHkgaW5kaWNhdGVzIGEg
YmluZGluZyBjaGFuZ2UsIHNvIHRoZSB3b3JkCiJiaW5kaW5ncyIgaW4gdGhlIHN1YmplY3QgaXMg
cmVkdW5kYW50OyBzb21ldGhpbmcgbGlrZSAiZHQtYmluZGluZ3M6CnRoZXJtYWw6IGFtbG9naWM6
IEFkZCBBOSB0aGVybWFsIGNvbnRyb2xsZXIiIHdvdWxkIG1hdGNoIERUIGJpbmRpbmcKY29udmVu
dGlvbnMuCgotLSAKU2FzaGlrbyBBSSByZXZpZXcgwrcgaHR0cHM6Ly9zYXNoaWtvLmRldi8jL3Bh
dGNoc2V0LzIwMjYxMjE4LWE5LXRoZXJtYWwtdjYtMC03ZTc4OTZlZmY2YzdAYW1sb2dpYy5jb20/
cGFydD0xCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwps
aW51eC1hbWxvZ2ljIG1haWxpbmcgbGlzdApsaW51eC1hbWxvZ2ljQGxpc3RzLmluZnJhZGVhZC5v
cmcKaHR0cDovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1hbWxv
Z2ljCg==
