Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E3BF606A32F
	for <linux-amlogic@archiver.kernel.org>; Sat, 19 Dec 2026 11:06:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=od9EHAgt;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F9CkALB6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=KixZcV5zEhWY3UQSebIwsc0dymmR0mTVIGV1gEBXKUk=; b=od9EHAgtLNTldVmmEBggyti0QU
	vxE7iFv3pjifYrMMcLoUVozKJEDGixVl1tEBlI7eZFwnuliAiQfY1XMgOsVo5YELb8MY7LVtEvb6p
	NC9cag69OtHm59qff4HlZNVZJfhBRxpJaFVyir0X1Mx6OzNVr/VwvrJTy6ZCveHJVlf25brumExud
	0fLOvNnPVFooTGbRAktkdd2jUPN2gXfk/Xqi+BdRC6Pj+MoAt5j8zNLr+3vHAN4MHDX+rnZ4tYgTi
	eqOVrqwvQOM9N1m95OjFm6F+emG5BK7+3lvyVmX4M+UaazGW6AKlORWNstb5uP4tSFi9ZDzt20jZO
	qVhhE63A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xesGu-00000004eOt-0pGE;
	Sat, 19 Dec 2026 11:06:40 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xesGq-00000004eO3-07Th
	for linux-amlogic@lists.infradead.org;
	Sat, 19 Dec 2026 11:06:38 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id BDBA94327D;
	Sat, 19 Dec 2026 11:06:35 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 66B7E1F000DA;
	Sat, 19 Dec 2026 11:06:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797678395;
	bh=lcMTFBfkoNNle4y17WojqS8ejzheN9v8ZN78n8hsL7s=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=F9CkALB67FwCN2PksKABVIvKQ/UCPhWK61MIjDyUE65P0cb02fb9T2qI+IfoPqhaN
	 KV+d13/bHCMMvH2TCG9lijjSLSOlxeQe9SyJEjiQ5NngHu/tISH8z77su4GeVWqNNU
	 JionY3ZDvTRE/IVsP52t29/D+3IhRoELl0jygcX1DnuEoJ00wGrnpXtoRJJ5H/l/Fg
	 tveinFObcBvWLTseE3eXvaIzl2m9F0DQQgWApCJTER7M+cumyt45Aasha/tRcnDQdg
	 soFtbTW7ems/IqFQQKLGNHxVQHN7Kfc/GV6HQT7Roqx7m/eVs3WgMlOZGgVFQY/HH2
	 4Q24DGNHFrhZw==
Message-ID: <sashiko-outbox-279373@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] reset: amlogic: Add SC2 reset controller
To: "Mayank Raut" <msingh2127@gmail.com>
Cc: devicetree@vger.kernel.org, linux-amlogic@lists.infradead.org, robh@kernel.org, conor+dt@kernel.org, neil.armstrong@linaro.org
In-Reply-To: <20261219-sc2-reset-v1-2-74419932c585@gmail.com>
References: <20261219-sc2-reset-v1-0-74419932c585@gmail.com>
 <20261219-sc2-reset-v1-2-74419932c585@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 19 Dec 2026 11:06:35 +0000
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
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW0xvd10gcmVzZXQ6IGFtbG9naWM6IHJl
ZHVuZGFudCBTQzIgbWF0Y2ggZW50cnkgaW5zdGVhZCBvZiBTNCBEVAogIGZhbGxiYWNrCi0tCgpj
b21taXQgOTYxNmFhNjIwZWQ2MDcyMmQzNGNhN2Q4ZTRiNzY0MmM1NDYzZjIyMwpBdXRob3I6IE1h
eWFuayBSYXV0IDxtc2luZ2gyMTI3QGdtYWlsLmNvbT4KCnJlc2V0OiBhbWxvZ2ljOiBBZGQgU0My
IHJlc2V0IGNvbnRyb2xsZXIKClRoaXMgY29tbWl0IGFkZHMgdGhlICJhbWxvZ2ljLG1lc29uLXNj
Mi1yZXNldCIgY29tcGF0aWJsZSBlbnRyeSB0bwptZXNvbl9yZXNldF9kdF9pZHNbXSBpbiB0aGUg
QW1sb2dpYyBNZXNvbiByZXNldCBkcml2ZXIsIHJldXNpbmcgdGhlCm1lc29uX3M0X3BhcmFtIGNv
bmZpZ3VyYXRpb24uCgo+IGRpZmYgLS1naXQgYS9kcml2ZXJzL3Jlc2V0L2FtbG9naWMvcmVzZXQt
bWVzb24uYyBiL2RyaXZlcnMvcmVzZXQvYW1sb2dpYy9yZXNldC1tZXNvbi5jCj4gaW5kZXggYzMw
M2U4NTkwZGQ2OC4uMTI0M2FjYTM1Yjk1ZSAxMDA2NDQKPiAtLS0gYS9kcml2ZXJzL3Jlc2V0L2Ft
bG9naWMvcmVzZXQtbWVzb24uYwo+ICsrKyBiL2RyaXZlcnMvcmVzZXQvYW1sb2dpYy9yZXNldC1t
ZXNvbi5jCj4gQEAgLTU1LDYgKzU1LDcgQEAgc3RhdGljIGNvbnN0IHN0cnVjdCBvZl9kZXZpY2Vf
aWQgbWVzb25fcmVzZXRfZHRfaWRzW10gPSB7Cj4gIAkgeyAuY29tcGF0aWJsZSA9ICJhbWxvZ2lj
LG1lc29uLWF4Zy1yZXNldCIsICAuZGF0YSA9ICZtZXNvbjhiX3BhcmFtfSwKPiAgCSB7IC5jb21w
YXRpYmxlID0gImFtbG9naWMsbWVzb24tYTEtcmVzZXQiLCAgIC5kYXRhID0gJm1lc29uX2ExX3Bh
cmFtfSwKPiAgCSB7IC5jb21wYXRpYmxlID0gImFtbG9naWMsbWVzb24tczQtcmVzZXQiLCAgIC5k
YXRhID0gJm1lc29uX3M0X3BhcmFtfSwKPiArCSB7IC5jb21wYXRpYmxlID0gImFtbG9naWMsbWVz
b24tc2MyLXJlc2V0IiwgIC5kYXRhID0gJm1lc29uX3M0X3BhcmFtfSwKPiAgCSB7IC5jb21wYXRp
YmxlID0gImFtbG9naWMsYzMtcmVzZXQiLCAgIC5kYXRhID0gJm1lc29uX3M0X3BhcmFtfSwKPiAg
CSB7IC5jb21wYXRpYmxlID0gImFtbG9naWMsdDctcmVzZXQiLCAgIC5kYXRhID0gJnQ3X3BhcmFt
fSwKPiAgCSB7IC8qIHNlbnRpbmVsICovIH0sCgpbU2V2ZXJpdHk6IExvd10KRG9lcyBtZXNvbl9y
ZXNldF9kdF9pZHNbXSBuZWVkIGEgc2VwYXJhdGUgYW1sb2dpYyxtZXNvbi1zYzItcmVzZXQgZW50
cnkKd2hlbiBpdCByZXVzZXMgbWVzb25fczRfcGFyYW0gdmVyYmF0aW0/CgpEb2N1bWVudGF0aW9u
L2RldmljZXRyZWUvYmluZGluZ3MvcmVzZXQvYW1sb2dpYyxtZXNvbi1yZXNldC55YW1sIGFscmVh
ZHkKcGFpcnMgYW1sb2dpYyxhNC1yZXNldCBhbmQgYW1sb2dpYyxhNS1yZXNldCB3aXRoIGFuIGFt
bG9naWMsbWVzb24tczQtcmVzZXQKZmFsbGJhY2ssIHNvIG5laXRoZXIgbmVlZHMgYW4gZW50cnkg
aW4gcmVzZXQtbWVzb24uYy4gIEEgc3RhbmRhbG9uZQpjb21wYXRpYmxlIHByZXZlbnRzIFNDMiBE
VEJzIGZyb20gYmluZGluZyBvbiBvbGRlciBrZXJuZWxzIHdpdGggUzQgc3VwcG9ydC4KCk1vdmlu
ZyBhbWxvZ2ljLG1lc29uLXNjMi1yZXNldCB1bmRlciB0aGF0IGZhbGxiYWNrIGJsb2NrIGluIGNv
bW1pdAoiZHQtYmluZGluZ3M6IHJlc2V0OiBhbWxvZ2ljLG1lc29uLXJlc2V0OiBBZGQgU0MyIiB3
b3VsZCBwcmVzZXJ2ZSB0aGUKU29DLXNwZWNpZmljIGNvbXBhdGlibGUgZm9yIGZ1dHVyZSBxdWly
a3MgYW5kIG1ha2UgdGhpcyBwYXRjaCB1bm5lY2Vzc2FyeS4KCi0tIApTYXNoaWtvIEFJIHJldmll
dyDCtyBodHRwczovL3Nhc2hpa28uZGV2LyMvcGF0Y2hzZXQvMjAyNjEyMTktc2MyLXJlc2V0LXYx
LTAtNzQ0MTk5MzJjNTg1QGdtYWlsLmNvbT9wYXJ0PTIKCl9fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fCmxpbnV4LWFtbG9naWMgbWFpbGluZyBsaXN0CmxpbnV4
LWFtbG9naWNAbGlzdHMuaW5mcmFkZWFkLm9yZwpodHRwOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2xpbnV4LWFtbG9naWMK
