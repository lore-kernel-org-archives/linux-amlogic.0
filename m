Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 630F3606A31F
	for <linux-amlogic@archiver.kernel.org>; Mon, 28 Dec 2026 12:03:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=L+tPrTrg;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JDGE0ZEs
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Dza0B7hNoZvsoJL+WcIped00kEzFVlGcPDyraBz3gjg=; b=L+tPrTrg9+0NMDWjmV1OkZZhLu
	w0iX0llx8+cLa4TwFPdElfbycUfzgErcjQc8q+P07AdvHmlWbsAdlh7JSXwS2mKX6OmtejScEmVhv
	2HhmqcI044n+vIsSOX+IVZ3veEDnVt03hSgd2fL9/w4YNo85kJVajb8twz4SyV17gsEPYOC/0ERy1
	IowhMIDljjhWbatSS0hN7P2SaNMkjUhBesW4o/YjCPC6Mqc94izf3pyg2sE28SEa2Zw0nKbpJPNTX
	z+KB/NpceGfnTDZpHHE4/eLvrTmBgySHe3fbBSV6jcnfXAjTqXV5U5VRPZHrYnvqiusSFJZLea5A+
	m4O/GeLg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi9SD-00000002AYz-41Gb;
	Mon, 28 Dec 2026 12:03:53 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi9SC-00000002AYb-2cLK
	for linux-amlogic@lists.infradead.org;
	Mon, 28 Dec 2026 12:03:52 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id BE1A561164;
	Mon, 28 Dec 2026 12:03:51 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5A3B01F000DD;
	Mon, 28 Dec 2026 12:03:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798459431;
	bh=wY+0Vt1FpjeNWI+n4qTSOKN0bD3zkvp75SuEVwV8e+A=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=JDGE0ZEsR+Kc6+gVmsDRidfPgyG+ei2bg4ldAmAT4cbl0GImWPx74M+gsynUgaId2
	 yEpONhdNz2DlivEdJnVJUH3T5q/OJ6lDPYtAx/MMu1E+8ft6SpPFXfYFAZL0zB1ITg
	 e9nd4xfYS75Rl3exjueyQWh+8FF7LEs+eQwjRQIdrNvVdaovMxPyE004uX/UKK9jGs
	 QDYu81s1Nrt2Yo3vvGbY4j5waihU9cTQGn+cZa5rY/9YRaX1KEoFY0FoItuR3p0OBZ
	 eU/mLyRudJ+29gVdqlOEBX2f+XwyIuoh0KL9N27E9CQcQ6iBLwe4DzGwCCD/REEgaX
	 P4Ad6fcmTEHRQ==
Message-ID: <sashiko-outbox-290349@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/3] dt-bindings: arm: amlogic: add Magicsee C400 Plus
 bindings
To: Josema <jomadeto@gmail.com>, linux-amlogic@lists.infradead.org
Cc: neil.armstrong@linaro.org
In-Reply-To: <20261228120030.816046-2-jomadeto@gmail.com>
References: <20261228120030.816046-1-jomadeto@gmail.com>
 <20261228120030.816046-2-jomadeto@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 28 Dec 2026 12:03:50 +0000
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
X-Spam-Status: No, score=-4.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW0xvd10gZHQtYmluZGluZ3M6IGFybTog
YW1sb2dpYzogcmVkdW5kYW50IHdvcmQgYmluZGluZ3MgaW4gY29tbWl0CiAgc3ViamVjdAotLQoK
Y29tbWl0IDhlMmUyZTc4YWQzMDM5Y2Y3NmRkZWI1OTdhNjI1ZTFkOTlmMmIyZmQKQXV0aG9yOiBK
b3NlbWEgPGpvbWFkZXRvQGdtYWlsLmNvbT4KCmR0LWJpbmRpbmdzOiBhcm06IGFtbG9naWM6IGFk
ZCBNYWdpY3NlZSBDNDAwIFBsdXMgYmluZGluZ3MKClRoaXMgY29tbWl0IGFkZHMgdGhlIG1hZ2lj
c2VlLGM0MDAtcGx1cyBib2FyZCBjb21wYXRpYmxlIHRvIHRoZSBBbWxvZ2ljCk1lc29uIEdYTSBT
OTEyIGJvYXJkIGJpbmRpbmdzLgoKPiBkdC1iaW5kaW5nczogYXJtOiBhbWxvZ2ljOiBhZGQgTWFn
aWNzZWUgQzQwMCBQbHVzIGJpbmRpbmdzCgpbU2V2ZXJpdHk6IExvd10KUGVyIERvY3VtZW50YXRp
b24vZGV2aWNldHJlZS9iaW5kaW5ncy9zdWJtaXR0aW5nLXBhdGNoZXMucnN0LCB0aGUKZHQtYmlu
ZGluZ3M6IHByZWZpeCBhbHJlYWR5IGluZGljYXRlcyB0aGlzIGlzIGEgYmluZGluZyBwYXRjaCwg
c28gdGhlCnRyYWlsaW5nICJiaW5kaW5ncyIgaXMgcmVkdW5kYW50LiAgQ291bGQgdGhpcyBiZSBz
aG9ydGVuZWQgdG8KImR0LWJpbmRpbmdzOiBhcm06IGFtbG9naWM6IGFkZCBNYWdpY3NlZSBDNDAw
IFBsdXMiPwoKLS0gClNhc2hpa28gQUkgcmV2aWV3IMK3IGh0dHBzOi8vc2FzaGlrby5kZXYvIy9w
YXRjaHNldC8yMDI2MTIyODEyMDAzMC44MTYwNDYtMS1qb21hZGV0b0BnbWFpbC5jb20/cGFydD0y
CgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpsaW51eC1h
bWxvZ2ljIG1haWxpbmcgbGlzdApsaW51eC1hbWxvZ2ljQGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0
cDovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1hbWxvZ2ljCg==
