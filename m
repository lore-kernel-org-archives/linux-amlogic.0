Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E678606A31A
	for <linux-amlogic@archiver.kernel.org>; Fri, 11 Dec 2026 08:01:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=CmS+7KCf;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d37yZAUp
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=LthczssLVoAufrLwwMLCahyBnL237hg58lpqlpT4hLc=; b=CmS+7KCfI/HOb5q7Nq8dFgIxTB
	PK8tCyw+hh+DyKABcRpV/AUc3hRDTXdq4hw0PptD8JjTqUyOCUzp38rBzp1euhdomK3yjC2NN8Xya
	wNGHvSq1FwiKpVzrJLMzqhxpcWN+gUWALmOP5v7DJ+vcJ6P1wZZuOeT6P3Tx3uolzX2YWX2GMEnC4
	lWX7JD5zgznR5v3XpwNHb/Xn9s5AIU04+wUNVrhtPokVfRLMOIXbc7h4dmGss2RSw7RZVl1m4NEbk
	CKWeudKA1yUkHqr9WXVqBmBtOun5nIPJ8uYTARH4+ZffLWp2iAKNLoHiITIJktDmuMEOcmqrJ5SA0
	jK25yiKQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbvZO-000000000z3-37tb;
	Fri, 11 Dec 2026 08:01:34 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbvZN-000000000yj-1Pwp
	for linux-amlogic@lists.infradead.org;
	Fri, 11 Dec 2026 08:01:33 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id CCFF9402AF;
	Fri, 11 Dec 2026 08:01:32 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 75A111F00A06;
	Fri, 11 Dec 2026 08:01:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796976092;
	bh=3P+ntiVQNSad5IamcLbMMveSGi0zDtJCFonwZ/SdWQk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=d37yZAUpeF9N247tPUI8wjR0GLW834ujIZhAEQpJh01q/XX42YGuGMjZnj+3P5Gma
	 j+ely3xyL21lPbeW5kE7AK6ktQoyymqytAk1nGGVHqgEnugUol6Vm6VdM9LV40IeMk
	 SkoVJRUxElEnIc7A0iEn4VaSIVSb4Mh3HOHGpvxJAuHtlot3pxxsM5WD7qydx3/j/I
	 KcY5gGBHl76rL1r9XlYa75UODHuvx2tHB/tb43Sn6eMiIDY0ROQON2tfbAdPKiegzn
	 Yadj4bcKy2VpDWzn4x4Kl0TMVifgbsE/2/LXfWWROHObOxEd+pGkHLP2mjandQ8IFY
	 tY2Ubi2R72lhQ==
Message-ID: <sashiko-outbox-262834@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 4/4] arm64: dts: amlogic: s7: use the real UART B
 pclk
To: "Carlo Caione" <ccaione@baylibre.com>
Cc: linux-amlogic@lists.infradead.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, neil.armstrong@linaro.org
In-Reply-To: <20261211-upstream-s7-clk-dt-v3-4-3ec9796b557b@baylibre.com>
References: <20261211-upstream-s7-clk-dt-v3-0-3ec9796b557b@baylibre.com>
 <20261211-upstream-s7-clk-dt-v3-4-3ec9796b557b@baylibre.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 08:01:32 +0000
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
b2dpYzogczc6IHNwbGl0IHVhcnRfYiBwY2xrIHVwZGF0ZSBicmVha3MKICBiaXNlY3RhYmlsaXR5
Ci0tCgpjb21taXQgM2NmYjQ2YTA2MmUzM2VhMDZiYTI0Mzc1YjYyYmNiZjAxNDFmY2JmNApBdXRo
b3I6IENhcmxvIENhaW9uZSA8Y2NhaW9uZUBiYXlsaWJyZS5jb20+Cgphcm02NDogZHRzOiBhbWxv
Z2ljOiBzNzogdXNlIHRoZSByZWFsIFVBUlQgQiBwY2xrCgpUaGlzIGNvbW1pdCB1cGRhdGVzIHRo
ZSB1YXJ0X2Igbm9kZSBpbiB0aGUgQW1sb2dpYyBTNyBkZXZpY2V0cmVlIHRvIHVzZQpDTEtJRF9T
WVNfVUFSVF9CIGZyb20gY2xrY19wZXJpcGhzIGFzIGl0cyBwY2xrIGluc3RlYWQgb2YgdGhlIHh0
YWwKcGxhY2Vob2xkZXIuCgo+IGRpZmYgLS1naXQgYS9hcmNoL2FybTY0L2Jvb3QvZHRzL2FtbG9n
aWMvYW1sb2dpYy1zNy5kdHNpIGIvYXJjaC9hcm02NC9ib290L2R0cy9hbWxvZ2ljL2FtbG9naWMt
czcuZHRzaQo+IGluZGV4IGQ2OTJiNzdhY2QzMjUuLjgwYWI2MGMwZWNhMTEgMTAwNjQ0Cj4gLS0t
IGEvYXJjaC9hcm02NC9ib290L2R0cy9hbWxvZ2ljL2FtbG9naWMtczcuZHRzaQo+ICsrKyBiL2Fy
Y2gvYXJtNjQvYm9vdC9kdHMvYW1sb2dpYy9hbWxvZ2ljLXM3LmR0c2kKClsgLi4uIF0KCj4gQEAg
LTIxNyw3ICsyMTgsNyBAQCB1YXJ0X2I6IHNlcmlhbEA3YTAwMCB7Cj4gIAkJCQkJICAgICAiYW1s
b2dpYyxtZXNvbi1zNC11YXJ0IjsKPiAgCQkJCXJlZyA9IDwweDAgMHg3YTAwMCAweDAgMHgxOD47
Cj4gIAkJCQlpbnRlcnJ1cHRzID0gPEdJQ19TUEkgMTY5IElSUV9UWVBFX0VER0VfUklTSU5HPjsK
PiAtCQkJCWNsb2NrcyA9IDwmeHRhbD4sIDwmeHRhbD4sIDwmeHRhbD47Cj4gKwkJCQljbG9ja3Mg
PSA8Jnh0YWw+LCA8JmNsa2NfcGVyaXBocyBDTEtJRF9TWVNfVUFSVF9CPiwgPCZ4dGFsPjsKPiAg
CQkJCWNsb2NrLW5hbWVzID0gInh0YWwiLCAicGNsayIsICJiYXVkIjsKPiAgCQkJCXN0YXR1cyA9
ICJkaXNhYmxlZCI7Cj4gIAkJCX07CgpbU2V2ZXJpdHk6IE1lZGl1bV0KRG9lcyBzcGxpdHRpbmcg
dGhpcyB1cGRhdGUgZnJvbSBjb21taXQgImFybTY0OiBkdHM6IGFtbG9naWM6IHM3OiBhZGQgdGhl
CnBlcmlwaGVyYWxzIGNsb2NrIGNvbnRyb2xsZXIiIGJyZWFrIGJpc2VjdGFiaWxpdHkgb24gUzcg
Ym9hcmRzPwoKQXQgdGhhdCBwcmVjZWRpbmcgY29tbWl0LCBjbGtjX3BlcmlwaHMgcHJvYmVzIHdo
aWxlIHVhcnRfYiBzdGlsbCBsaXN0cyB4dGFsCmZvciBpdHMgcGNsay4gIEluIGRyaXZlcnMvY2xr
L21lc29uL3M3LXBlcmlwaGVyYWxzLmMsIHM3X3N5c191YXJ0X2IgaGFzIG5vCkNMS19JR05PUkVf
VU5VU0VEIG9yIENMS19JU19DUklUSUNBTCBmbGFnLCBzbyBjbGtfZGlzYWJsZV91bnVzZWQoKSBn
YXRlcyBvZmYKdGhlIGJ1cyBjbG9jayBhdCBsYXRlIGJvb3QuCgpPbiBib2FyZHMgdXNpbmcgdWFy
dF9iIGFzIHNlcmlhbDAgKHN1Y2ggYXMgQlAyMDEpLCB0aGlzIGJyZWFrcyB0aGUgYWN0aXZlCnNl
cmlhbCBjb25zb2xlIGFuZCBjYW4gaGFuZyBzdWJzZXF1ZW50IFVBUlQgcmVnaXN0ZXIgYWNjZXNz
ZXMuICBTaG91bGQgdGhpcwpjaGFuZ2UgYmUgc3F1YXNoZWQgaW50byBjb21taXQgImFybTY0OiBk
dHM6IGFtbG9naWM6IHM3OiBhZGQgdGhlIHBlcmlwaGVyYWxzCmNsb2NrIGNvbnRyb2xsZXIiPwoK
LS0gClNhc2hpa28gQUkgcmV2aWV3IMK3IGh0dHBzOi8vc2FzaGlrby5kZXYvIy9wYXRjaHNldC8y
MDI2MTIxMS11cHN0cmVhbS1zNy1jbGstZHQtdjMtMC0zZWM5Nzk2YjU1N2JAYmF5bGlicmUuY29t
P3BhcnQ9NAoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18K
bGludXgtYW1sb2dpYyBtYWlsaW5nIGxpc3QKbGludXgtYW1sb2dpY0BsaXN0cy5pbmZyYWRlYWQu
b3JnCmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtYW1s
b2dpYwo=
