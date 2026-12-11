Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0982D606A31A
	for <linux-amlogic@archiver.kernel.org>; Fri, 11 Dec 2026 08:05:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=CqIZqjtZ;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SRg4rHyn
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=o38iWEYVplo91Fy8paMm08vU6WKippw5bfL2kFF4s+I=; b=CqIZqjtZYMGD1z7kkK0ksCXn9S
	5DokF3X5GxIYp0R5hEtrVwzIf6CRgGGF5o+ddUpJDG1/iOc9cSYnGaIRMDQuQjV7OQzhXkz07bSSy
	aHoSTvTN8SM8rrAVlYh1KYAr1jThtBk4o1eRoL4+z2f2N0MDIegSABUjYy2tvlaBdOHari+4/p4bs
	PpODulyFOHSspIsD+iClzBzXRBPpIDtcTVvpX/y8Sm9q9cB4SD4pWekyERQc6gyKU5OZvJk53iFy8
	tfqNjanP9JwNRGEXDoqmqWZ3ia1d3DdhTiBQA0+laxCS3kkh3T3lrGAMVCbEgcSWvl04yzt9ihVHR
	ukzAfBJw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbvcv-000000001Qb-3I2K;
	Fri, 11 Dec 2026 08:05:13 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbvcu-000000001QT-3iWR
	for linux-amlogic@lists.infradead.org;
	Fri, 11 Dec 2026 08:05:12 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 3027E61B12;
	Fri, 11 Dec 2026 08:05:12 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9B6301F00A10;
	Fri, 11 Dec 2026 08:05:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796976311;
	bh=zscoVBxLjKDpW9pKxitqPglo7VWAmm7w/3z1VoOSb0k=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=SRg4rHynRiAyQJv5f6hnDml5T20OrefgE7UkpkIXjBcn24uxI0yxtCJlDtO8VN+RH
	 EIf/FidpePGFwXXW/th7BV41EtZEs9ZAOfnZWfOtW+etDOY0r8Mx0gcw29XlBwnpVO
	 plWwND8haoI/EAtKBBJdVjazyfmsADUZonelJJEWnzSJVFpRyDsd0ldPgs7njPk56B
	 GoZCEBfCB5sV8tgcyeB4Yx1jAgiBYhaV+eac1X98J/3HR5Q9pPKICKD9pW42MGeP0d
	 E/NDLtmx2Fm3wxzRDLeampXCVPHBDQ/HRcdbdQkO3MWf6VPsGNWpapEhJuFWoufRkB
	 +l1T2bXApjQJw==
Message-ID: <sashiko-outbox-262838@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 3/4] arm64: dts: amlogic: s7: add the peripherals
 clock controller
To: "Carlo Caione" <ccaione@baylibre.com>
Cc: linux-amlogic@lists.infradead.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, neil.armstrong@linaro.org
In-Reply-To: <20261211-upstream-s7-clk-dt-v3-3-3ec9796b557b@baylibre.com>
References: <20261211-upstream-s7-clk-dt-v3-0-3ec9796b557b@baylibre.com>
 <20261211-upstream-s7-clk-dt-v3-3-3ec9796b557b@baylibre.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 08:05:11 +0000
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
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW01lZGl1bV0gYXJtNjQ6IGR0czogYW1s
b2dpYzogczc6IGFkZGluZyBjbGtjX3BlcmlwaHMgbGVhdmVzIHVhcnRfYgogIHBjbGsgdW5jbGFp
bWVkCi0tCgpjb21taXQgNmIyNmE4ZjdhYmY2NGMzNDMyM2RjMzI3YWMxMDQxOTZjOTYwNjQ1ZQpB
dXRob3I6IENhcmxvIENhaW9uZSA8Y2NhaW9uZUBiYXlsaWJyZS5jb20+Cgphcm02NDogZHRzOiBh
bWxvZ2ljOiBzNzogYWRkIHRoZSBwZXJpcGhlcmFscyBjbG9jayBjb250cm9sbGVyCgpUaGlzIGNv
bW1pdCBhZGRzIHRoZSBjbGtjX3BlcmlwaHMgcGVyaXBoZXJhbHMgY2xvY2sgY29udHJvbGxlciBu
b2RlIHRvCnRoZSBBbWxvZ2ljIFM3IGJhc2UgZGV2aWNldHJlZS4KCj4gZGlmZiAtLWdpdCBhL2Fy
Y2gvYXJtNjQvYm9vdC9kdHMvYW1sb2dpYy9hbWxvZ2ljLXM3LmR0c2kgYi9hcmNoL2FybTY0L2Jv
b3QvZHRzL2FtbG9naWMvYW1sb2dpYy1zNy5kdHNpCj4gaW5kZXggNzliZmEwM2NlZDlkOC4uZDY5
MmI3N2FjZDMyNSAxMDA2NDQKPiAtLS0gYS9hcmNoL2FybTY0L2Jvb3QvZHRzL2FtbG9naWMvYW1s
b2dpYy1zNy5kdHNpCj4gKysrIGIvYXJjaC9hcm02NC9ib290L2R0cy9hbWxvZ2ljL2FtbG9naWMt
czcuZHRzaQo+IEBAIC0xNjIsNiArMTYyLDQwIEBAIGFwYjogYnVzQGZlMDAwMDAwIHsKPiAgCQkJ
I3NpemUtY2VsbHMgPSA8Mj47Cj4gIAkJCXJhbmdlcyA9IDwweDAgMHgwIDB4MCAweGZlMDAwMDAw
IDB4MCAweDQ4MDAwMD47Cj4gIAo+ICsJCQljbGtjX3BlcmlwaHM6IGNsb2NrLWNvbnRyb2xsZXJA
MCB7Cj4gKwkJCQljb21wYXRpYmxlID0gImFtbG9naWMsczctcGVyaXBoZXJhbHMtY2xrYyI7Cj4g
KwkJCQlyZWcgPSA8MHgwIDB4MCAweDAgMHg0OWM+Owo+ICsJCQkJI2Nsb2NrLWNlbGxzID0gPDE+
OwoKW1NldmVyaXR5OiBNZWRpdW1dCkRvZXMgYWRkaW5nIGNsa2NfcGVyaXBocyB3aXRob3V0IHN3
aXRjaGluZyB1YXJ0X2IgdG8gaXRzIHJlYWwgcGNsayBicmVhawpib290IGFuZCBnaXQgYmlzZWN0
IG9uIEFtbG9naWMgUzcgYm9hcmRzPwoKQXQgdGhpcyBjb21taXQsIHVhcnRfYiBpbiBhbWxvZ2lj
LXM3LmR0c2kgc3RpbGwgdXNlcyA8Jnh0YWw+IGZvciBwY2xrLCBzbwpzN19zeXNfdWFydF9iIHJl
bWFpbnMgdW5jbGFpbWVkLiAgQmVjYXVzZSBzN19zeXNfdWFydF9iIGhhcyBubwpDTEtfSVNfQ1JJ
VElDQUwgb3IgQ0xLX0lHTk9SRV9VTlVTRUQgZmxhZywgY2xrX2Rpc2FibGVfdW51c2VkKCkgZ2F0
ZXMgb2ZmCnRoZSBzZXJpYWwwIGNvbnNvbGUgY2xvY2sgb24gYW1sb2dpYy1zNy1zODA1eDMtYnAy
MDEgYW5kIGhhbmdzIGJvb3QuCgpBbHRob3VnaCBjb21taXQgImFybTY0OiBkdHM6IGFtbG9naWM6
IHM3OiB1c2UgdGhlIHJlYWwgVUFSVCBCIHBjbGsiIGxhdGVyCmluIHRoaXMgc2VyaWVzIGZpeGVz
IHVhcnRfYiwgZm9sZGluZyB0aGF0IGNoYW5nZSBpbnRvIHRoaXMgY29tbWl0IHdvdWxkCmtlZXAg
dGhlIHRyZWUgYmlzZWN0YWJsZS4KCi0tIApTYXNoaWtvIEFJIHJldmlldyDCtyBodHRwczovL3Nh
c2hpa28uZGV2LyMvcGF0Y2hzZXQvMjAyNjEyMTEtdXBzdHJlYW0tczctY2xrLWR0LXYzLTAtM2Vj
OTc5NmI1NTdiQGJheWxpYnJlLmNvbT9wYXJ0PTMKCl9fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fCmxpbnV4LWFtbG9naWMgbWFpbGluZyBsaXN0CmxpbnV4LWFt
bG9naWNAbGlzdHMuaW5mcmFkZWFkLm9yZwpodHRwOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWls
bWFuL2xpc3RpbmZvL2xpbnV4LWFtbG9naWMK
