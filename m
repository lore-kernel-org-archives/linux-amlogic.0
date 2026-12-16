Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11316606A33D
	for <linux-amlogic@archiver.kernel.org>; Wed, 16 Dec 2026 11:28:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Eh/hwEGy;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J1Qdz/dr
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=OX7xIYnvKoSfLmuGDegghtR83Dy+rOcGoATBWlN51S0=; b=Eh/hwEGyFX5DZ9q7GCXw48NKLM
	b3lmgxbwPY8i8kYFZKhzxUWeLlSQ1FUucUyJ4ZS1ditTCWpahWzxkbLUDzA5uavoc9lpL3RNhpNF+
	BZph4cYYshtX7wr6pD2rUfsONn5oTk3yRX5B+BYRYGN4XIEPgiiQ17Mt43AXYtom5uztecXhbhSYM
	Dt44EVrabt8zXADGfr5uaZXPKfKfNQHJVMTxn+jjTcg4TcyxExQ1EFWPAqMRwAfIF7kCSFydbFybK
	gSAMqLokL0bqmBm+6D+dekrM04aPY4Jxyy25iSz3ATQyzPCH5X5vtiDiqwVGwAFR1LOYMpbnS+/6W
	84JrSQuQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdnBF-0000000DZLV-0iwg;
	Wed, 16 Dec 2026 11:28:21 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdnBD-0000000DZKu-2iOF
	for linux-amlogic@lists.infradead.org;
	Wed, 16 Dec 2026 11:28:20 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id B225961E06;
	Wed, 16 Dec 2026 11:28:18 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 28F081F00936;
	Wed, 16 Dec 2026 11:28:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797420498;
	bh=XUKksovxc1mi5DLtnx5eMvf0bSq8ko3Ejexz8DuQHaY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=J1Qdz/drUeqp5OkhYAKz863ZCmW+Lf6AoAwUC0H3gFbUprhuh0l6Ww9JtQ3fWqC8l
	 TdLS2vXRLe7nFl9CYTEGGBMYKnVgPohgouNQMHOLSJXpNFXFQXDqzA0OJUFQWisOFi
	 orOimqGn+yzBPfmmzFk5Yd9zG8LOFtRvyarIsGv4t9Cna3RMX/YeOkjoRHAtaGQfA9
	 OQP4/KTbSSGid1zlHqPAQuApAIr2wZFxdnIPSu5L0eh0c8cTR03hKMAlk0YcgO6qHU
	 t3WQmIOivTrMhtuu0MGIc/ytbDL3/DPc+eyV/bd+csp1UO51VqZgM0UCWBK24vt6PJ
	 nI138xKY0Dr+Q==
Message-ID: <sashiko-outbox-272892@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 5/7] ASoC: meson: aiu: add I2S Capture DAI
To: "Valerio Setti" <vsetti@baylibre.com>
Cc: linux-sound@vger.kernel.org, devicetree@vger.kernel.org, linux-amlogic@lists.infradead.org, robh@kernel.org, conor+dt@kernel.org, neil.armstrong@linaro.org
In-Reply-To: <20261216-audin-v6-5-8589dad916ff@baylibre.com>
References: <20261216-audin-v6-0-8589dad916ff@baylibre.com>
 <20261216-audin-v6-5-8589dad916ff@baylibre.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 11:28:17 +0000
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
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW01lZGl1bV0gQVNvQzogbWVzb246IHVu
bG9ja2VkIGRhdGEgcmFjZSBpbgogIGFpdV9lbmNvZGVyX2kyc19wY21faHdfcnVsZSgpCi0tCgpj
b21taXQgNWM4N2YxMmY1M2Y4MTE5MjEwNTFmZDdlN2VhNzljMTU4MTIzZjFiZQpBdXRob3I6IFZh
bGVyaW8gU2V0dGkgPHZzZXR0aUBiYXlsaWJyZS5jb20+CgpBU29DOiBtZXNvbjogYWl1OiBhZGQg
STJTIENhcHR1cmUgREFJCgpUaGlzIGNvbW1pdCBhZGRzIGEgMi1jaGFubmVsIFMxNl9MRSBjYXB0
dXJlIHN0cmVhbSB0byBDUFVfSTJTX0VOQ09ERVIgaW4KYWl1X2NwdV9kYWlfZHJ2W10gc28gdGhl
IEkyUyBlbmNvZGVyIERBSSBzdXBwb3J0cyBib3RoIHBsYXliYWNrIGFuZCBjYXB0dXJlLgoKPiBk
aWZmIC0tZ2l0IGEvc291bmQvc29jL21lc29uL2FpdS5jIGIvc291bmQvc29jL21lc29uL2FpdS5j
Cj4gaW5kZXggY2M4OTA1Nzk0ODdhYy4uN2JlMjg4Y2JkZWM2MSAxMDA2NDQKPiAtLS0gYS9zb3Vu
ZC9zb2MvbWVzb24vYWl1LmMKPiArKysgYi9zb3VuZC9zb2MvbWVzb24vYWl1LmMKPiBAQCAtMTUz
LDYgKzE1MywxMyBAQCBzdGF0aWMgc3RydWN0IHNuZF9zb2NfZGFpX2RyaXZlciBhaXVfY3B1X2Rh
aV9kcnZbXSA9IHsKPiAgCQkJLnJhdGVzID0gU05EUlZfUENNX1JBVEVfODAwMF8xOTIwMDAsCj4g
IAkJCS5mb3JtYXRzID0gQUlVX0ZPUk1BVFMsCj4gIAkJfSwKPiArCQkuY2FwdHVyZSA9IHsKPiAr
CQkJLnN0cmVhbV9uYW1lID0gIkkyUyBFbmNvZGVyIENhcHR1cmUiLAo+ICsJCQkuY2hhbm5lbHNf
bWluID0gMiwKPiArCQkJLmNoYW5uZWxzX21heCA9IDIsCj4gKwkJCS5yYXRlcyA9IFNORFJWX1BD
TV9SQVRFXzgwMDBfMTkyMDAwLAo+ICsJCQkuZm9ybWF0cyA9IFNORFJWX1BDTV9GTVRCSVRfUzE2
X0xFLAo+ICsJCX0sCj4gIAkJLm9wcyA9ICZhaXVfZW5jb2Rlcl9pMnNfZGFpX29wcywKPiAgCQku
c3ltbWV0cmljX3JhdGUgPSAxLAo+ICAJfSwKCltTZXZlcml0eTogTWVkaXVtXQpEb2VzIGVuYWJs
aW5nIHRoZSBjYXB0dXJlIHN0cmVhbSBhY3RpdmF0ZSBhbiB1bmxvY2tlZCBkYXRhIHJhY2Ugb24K
Z3hfc3RyZWFtLT5jaGFubmVscyBhbmQgZ3hfc3RyZWFtLT53aWR0aCBpbiBhaXVfZW5jb2Rlcl9p
MnNfcGNtX2h3X3J1bGUoKT8KCldpdGggY2FwdHVyZSBkZWZpbmVkLCBhaXVfZW5jb2Rlcl9pMnNf
cHJvYmVfZGFpKCkgYWxsb2NhdGVzIGEgY2FwdHVyZQpneF9zdHJlYW0sIHNvIG90aGVyX3N0cmVh
bSBiZWNvbWVzIG5vbi1OVUxMIGluIGFpdV9lbmNvZGVyX2kyc19zdGFydHVwKCkKYW5kIGluc3Rh
bGxzIGFpdV9lbmNvZGVyX2kyc19wY21faHdfcnVsZSgpIG9uIEdYIHBsYXRmb3Jtcy4KCnNuZF9w
Y21faHdfcmVmaW5lKCkgcnVucyB0aGF0IHJ1bGUgdW5kZXIgb25seSB0aGUgY2FsbGluZyBmcm9u
dGVuZCdzCnJ1bnRpbWUtPmJ1ZmZlcl9tdXRleCwgd2l0aG91dCBjYXJkLT5wY21fbXV0ZXggb3Ig
b3RoZXItPmxvY2suICBBdCB0aGUKc2FtZSB0aW1lLCB0aGUgb3Bwb3NpdGUgZnJvbnRlbmQgd3Jp
dGVzIHRzLT53aWR0aCBhbmQgdHMtPmNoYW5uZWxzIGluCmFpdV9lbmNvZGVyX2kyc19od19wYXJh
bXMoKSBvciBhaXVfZW5jb2Rlcl9pMnNfaHdfZnJlZSgpIHdpdGhvdXQgdHMtPmxvY2s6CgpDUFUw
IChwbGF5YmFjaykgICAgICAgICAgICAgICAgICAgICBDUFUxIChjYXB0dXJlKQphaXVfZW5jb2Rl
cl9pMnNfaHdfcGFyYW1zKCkgICAgICAgICBzbmRfcGNtX2h3X3JlZmluZSgpCiAgLyogOGNoLzI0
LWJpdCAtPiAyY2gvMTYtYml0ICovCiAgdHMtPndpZHRoID0gMTY7CiAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgYWl1X2VuY29kZXJfaTJzX3BjbV9od19ydWxlKCkKICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgIG90aGVyLT5jaGFubmVscyA9PSA4CiAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICBvdGhlci0+d2lkdGggPT0gMTYg
IDwtLSB0b3JuIHJlYWQKICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgIGFp
dV9lbmNvZGVyX2lzX2JzX3F1aXJrKDgsIDE2KQogIHRzLT5jaGFubmVscyA9IDI7CgpJbiB0aGF0
IHdpbmRvdywgdGhlIGNhcHR1cmUgc3RyZWFtIHNlZXMgYSBmYWxzZSBicy1xdWlyayBwYWlyICg4
IGNoYW5uZWxzLAoxNiBiaXRzKSwgbmFycm93cyBjaGFubmVscyB0byBbOCwgOF0sIGFuZCBmYWls
cyBTTkRSVl9QQ01fSU9DVExfSFdfUkVGSU5FCm9yIFNORFJWX1BDTV9JT0NUTF9IV19QQVJBTVMg
d2l0aCAtRUlOVkFMIGV2ZW4gdGhvdWdoIG5laXRoZXIgc3RyZWFtIHVzZXMKdGhlIHF1aXJrLgoK
SWYgYWl1X2VuY29kZXJfaTJzX2h3X2ZyZWUoKSB6ZXJvZXMgdHMtPmNoYW5uZWxzIGJldHdlZW4g
dGhlIGVhcmx5IGNoZWNrCmFuZCB0aGUgcXVpcmsgY2hlY2sgaW4gYWl1X2VuY29kZXJfaTJzX3Bj
bV9od19ydWxlKCksIHRoZSBydWxlIGNhbiBhbHNvCmZhbGwgdGhyb3VnaCBpbnRvIHRoZSBhY3Rp
dmUgY29uc3RyYWludCBicmFuY2guCgpQcm90ZWN0aW5nIHRoZSB1cGRhdGVzIHRvIHRzLT5waHlz
aWNhbF93aWR0aCwgdHMtPndpZHRoLCBhbmQgdHMtPmNoYW5uZWxzCmluIGFpdV9lbmNvZGVyX2ky
c19od19wYXJhbXMoKSBhbmQgYWl1X2VuY29kZXJfaTJzX2h3X2ZyZWUoKSB3aXRoIHRzLT5sb2Nr
LAphbmQgc25hcHNob3R0aW5nIG90aGVyLT5jaGFubmVscyBhbmQgb3RoZXItPndpZHRoIHVuZGVy
IG90aGVyLT5sb2NrIGluCmFpdV9lbmNvZGVyX2kyc19wY21faHdfcnVsZSgpLCB3b3VsZCBhdm9p
ZCBib3RoIHRoZSByYWNlIGFuZCB0b3JuIHJlYWRzLgoKLS0gClNhc2hpa28gQUkgcmV2aWV3IMK3
IGh0dHBzOi8vc2FzaGlrby5kZXYvIy9wYXRjaHNldC8yMDI2MTIxNi1hdWRpbi12Ni0wLTg1ODlk
YWQ5MTZmZkBiYXlsaWJyZS5jb20/cGFydD01CgpfX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fXwpsaW51eC1hbWxvZ2ljIG1haWxpbmcgbGlzdApsaW51eC1hbWxv
Z2ljQGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0cDovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1h
bi9saXN0aW5mby9saW51eC1hbWxvZ2ljCg==
