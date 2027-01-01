Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFF9C606A31F
	for <linux-amlogic@archiver.kernel.org>; Fri,  1 Jan 2027 17:48:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=fmgjWsdr;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hqevLzdE
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Cc:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=yQ6wey08w9RjJxbUpPwVLjjKOsurbBK/sYd30QaR2zk=; b=fmgjWsdrnVph+dNkIDAwmP7SW4
	/sVmerUfoW8eeMm+Qs1K/BcdJBm/ogaP5lLhlTte5Gk52Yi2QiIgMnYGUuA5VjkKODp+7/Lgp8v9n
	nnbxvFLnFOTcE7dBl8RKT9MGevAeBCoGG5mUcsE8aPxgD5HFVV5cZ6RwoVogbGQMQLy7JTmc2ANs2
	AK831dcVHs5nH6AP8CIdB/qHzeDOIMZPM+w01aPgK4ecNKzXyK86hwbfUb0zQpk9Y2PqtRbvv3US/
	2nC9M25dyIutvfEdZ2ehOu9pg3KQzXPBwtD4niY1n6+rqWIUnLKF4nRBsq4Av74fBPD4L5J5RUJWZ
	1RovsAnw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjgkD-00000001juH-0Cuv;
	Fri, 01 Jan 2027 17:48:49 +0000
Received: from mail-wm1-x32a.google.com ([2a00:1450:4864:20::32a])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjgjL-00000001jX5-3FFM
	for linux-amlogic@lists.infradead.org;
	Fri, 01 Jan 2027 17:48:11 +0000
Received: by mail-wm1-x32a.google.com with SMTP id 5b1f17b1804b1-4bf4c2d96e1so8680895e9.3
        for <linux-amlogic@lists.infradead.org>; Fri, 01 Jan 2027 09:47:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798825664; x=1799430464; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ERU0rXqvFzrGrmfDRA+7cLCwZ/73YDqhrSewkyWMWO4=;
        b=hqevLzdE0/gP81bgZPSil5O5QWo6PATNUxPtA/ssjuv7CE73UOja+gvB6YlFZOYKCM
         T+hkDKBo1Jl+5JdG2xc2mZuAh+Vmy+SrSfAT69iboNQ2dIG4BbSxh48+fbrT7GyTrScP
         u98tpgg0nXVMoEXYBIvnkEX9fX5/3/psno3LHUF0h4jmHmeiiHbNZMb5pxp4HFdr6EFf
         DNLgOTDGDrNoPvzPVtDbeSRxyVNwb8iEL5Bpkf+P9rodn+jY5mHxjMUzRnqXihrhbyMY
         r3DSYf7eT2HR6fr+9pN1lPMp1qwKF6aWhrupiswJJ/i/LOf18dlRVb7X3ptpheNJlzKQ
         bxOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798825664; x=1799430464;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ERU0rXqvFzrGrmfDRA+7cLCwZ/73YDqhrSewkyWMWO4=;
        b=ore8u2qtfEqmc/Vt5FxoZwO7TQXzXBbBl7F+qSVWTdMeQ6DeacRHAeVtAqR7/T92zi
         0w8+8vRKS1oaNK2FqB6ww1EmaTnmw5Bcu5kvpgQseDWcHi+8SWZDewqt0kEHLCiE3i5O
         DE2qj1ejeSJsRITT6sWO1LJT18DCJ2Q+pl31U7n+OWykAh9A1YCjmrob/iicqLp7CapZ
         EMHiKaMA8/x/r1GB8KI09LPQfNZhlZLHYSXN+mxFmunB++99FsJdZu5N4hTzK0aOUq2c
         +FEsML2QXMPaJAkNV6THWQbAgELeeIzZt4MV5/ylKgwA/CtrLG/758Y1angFBKofkhvy
         BHVw==
X-Forwarded-Encrypted: i=1; AL+hErElX5VopSlfKNGZMuX3LcqwxThI8jHQPSWe1g0Hk4rGXm3w2OoBuLwx68qKrclfbz5Hbo7h3UjZbBoBcMat@lists.infradead.org
X-Gm-Message-State: AB4q+uEqyC8e5wXZ14HsGPaGTFf/GmwTJzVzToDcFCTxhk3GteZMxhvH
	Jld5tQxd14LJdNY/DQCVwpnEFtWrhzEah9vfJJlvUg8BO5k2THZTAWsE
X-Gm-Gg: AZFdTZfksJJUPOyEq5rP1gharzBE+oq1kFf91rjcpTYnEST2ntjDqkAJdApUG8/me8O
	osf5zxyOc9FOxwdfbZpdVGbFY5boCIAYTqgmi9i5eUwnLPDpyOhKBB4FjNgRBp4A3C3BwHgvEc4
	3PJ9POQpPiW7YIk5ozTxtBKIKvYQ1WW+/iB3cjHVMR6m4KsKGS0/bR/CtKTuKHZfMMfUs9+HPsP
	Lh7zw5JE1HDTtmLD4ICcodrQh4v53FVCxTvUOL5RP9UrO73lXrEUDfGlyXLdcH2TTtqFTSF994K
	OGvBDM3W7q4/vBTYiWy1+za/pzE3M6/IANipsMNqYQJvFbHcAOyuV9m1rATjGcxs65PGoxrSuuk
	PRPg2jk6gRXEYaR7IFJFg34Zo+30dOzGzg/I20uBaKWS+X6125db+g8dM7ccN16CjKUEjxpwujA
	2TDER1c6fQ9zEoPDmIb0RNGjCBvJirykG1UBKfV9bR2KOEN9vyDkbmGWAIDgbZoYfRKoNFSE3FY
	bCHaKwSrV0uGZPwLFVV/yMyxoZEUz/SmmVkYCC+dumCKdjHEFn6faDhxztYhPh3JQrP04b9gnb3
	4/PM6pRZz7Qkufn/BYgRwJK+N657x85VjdfSUcjT/N3Q8IPJvIWYgyKRhMXOoZCb/idEnGSV1wq
	e8clSdXC7y4IlYY5wQ1F88I+WO4YB14B39K6c5QNu
X-Received: by 2002:a05:600c:3baa:b0:4bd:d328:83d4 with SMTP id 5b1f17b1804b1-4bdd3288777mr472339375e9.3.1798825663874;
        Fri, 01 Jan 2027 09:47:43 -0800 (PST)
Received: from DESKTOP-OSK5VOE ([2a01:e0a:d10:7e20:e1a8:a691:7fba:7056])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb0dd40a5sm945066925e9.1.2027.01.01.09.47.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 09:47:43 -0800 (PST)
From: =?UTF-8?q?St=C3=A9phane=20ANCELOT?= <sancelot88@gmail.com>
To: linux-media@vger.kernel.org
Subject: [PATCH 07/10] media: meson: vdec: vp9: wait for a CAPTURE buffer
Date: Fri,  1 Jan 2027 18:46:56 +0100
Message-ID: <20270101174659.883-8-sancelot88@gmail.com>
X-Mailer: git-send-email 2.53.0.windows.1
In-Reply-To: <20270101174659.883-1-sancelot88@gmail.com>
References: <20270101174659.883-1-sancelot88@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Note: CRM114 invocation failed
X-Spam-Score: -1.9 (-)
X-BeenThere: linux-amlogic@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-amlogic.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-amlogic/>
List-Post: <mailto:linux-amlogic@lists.infradead.org>
List-Help: <mailto:linux-amlogic-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-amlogic>,
 <mailto:linux-amlogic-request@lists.infradead.org?subject=subscribe>
Cc: neil.armstrong@linaro.org, nicolas.dufresne@collabora.com, martin.blumenstingl@googlemail.com, khilman@baylibre.com, linux-staging@lists.linux.dev, linux-kernel@vger.kernel.org, doruk@0sec.ai, gregkh@linuxfoundation.org, linux-amlogic@lists.infradead.org, mchehab@kernel.org, sancelot88@gmail.com, linux-arm-kernel@lists.infradead.org, jbrunet@baylibre.com
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "linux-amlogic" <linux-amlogic-bounces@lists.infradead.org>
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

V2l0aG91dCBhIGZyZWUgQ0FQVFVSRSBidWZmZXIgdGhlIG5leHQgcGljdHVyZSBpcyBub3Qgc3Rh
cnRlZCwgYW5kIG5vdGhpbmcKc3RhcnRzIGl0IGxhdGVyOiBwbGF5YmFjayBmcmVlemVzLgoKUmVt
ZW1iZXIgaXQsIGFuZCBzdGFydCB0aGUgcGljdHVyZSB3aGVuIHVzZXJzcGFjZSBxdWV1ZXMgYSBi
dWZmZXIuIFRoZQplc3BhcnNlciB3b3JrIGRvZXMgdGhpczogaXQgcnVucyBmb3IgZWFjaCBxdWV1
ZWQgYnVmZmVyLCB1bmRlciB0aGUgc2Vzc2lvbgpsb2NrLiBGb3JnZXQgaXQgaW4gYSBmbHVzaCwg
YXMgdGhlIHJlZmVyZW5jZXMgYXJlIGZyZWVkIHRoZXJlLgoKVGhpcyBpcyBubyBsb25nZXIgYW4g
ZXJyb3I6IGxvd2VyIHRoZSBtZXNzYWdlIHRvIGRldl9kYmcoKS4KClRoZSBhbmFseXNpcywgdGhl
IHBhdGNoIGFuZCB0aGlzIHRleHQgd2VyZSB3cml0dGVuIHdpdGggYW4gQUkgYXNzaXN0YW50CihD
bGF1ZGUgQ29kZSkuCgpGaXhlczogMDBjNDMwODhhYTY4ICgibWVkaWE6IG1lc29uOiB2ZGVjOiBh
ZGQgVlA5IGRlY29kZXIgc3VwcG9ydCIpClNpZ25lZC1vZmYtYnk6IFN0w6lwaGFuZSBBTkNFTE9U
IDxzYW5jZWxvdDg4QGdtYWlsLmNvbT4KLS0tCiBkcml2ZXJzL3N0YWdpbmcvbWVkaWEvbWVzb24v
dmRlYy9jb2RlY192cDkuYyB8IDIwICsrKysrKysrKysrKysrKysrKystCiBkcml2ZXJzL3N0YWdp
bmcvbWVkaWEvbWVzb24vdmRlYy9lc3BhcnNlci5jICB8ICA5ICsrKysrLS0tLQogZHJpdmVycy9z
dGFnaW5nL21lZGlhL21lc29uL3ZkZWMvdmRlYy5oICAgICAgfCAgMiArKwogMyBmaWxlcyBjaGFu
Z2VkLCAyNiBpbnNlcnRpb25zKCspLCA1IGRlbGV0aW9ucygtKQoKZGlmZiAtLWdpdCBhL2RyaXZl
cnMvc3RhZ2luZy9tZWRpYS9tZXNvbi92ZGVjL2NvZGVjX3ZwOS5jIGIvZHJpdmVycy9zdGFnaW5n
L21lZGlhL21lc29uL3ZkZWMvY29kZWNfdnA5LmMKaW5kZXggMzNmMmE2NWFmLi5kMTAyOGNlNmIg
MTAwNjQ0Ci0tLSBhL2RyaXZlcnMvc3RhZ2luZy9tZWRpYS9tZXNvbi92ZGVjL2NvZGVjX3ZwOS5j
CisrKyBiL2RyaXZlcnMvc3RhZ2luZy9tZWRpYS9tZXNvbi92ZGVjL2NvZGVjX3ZwOS5jCkBAIC00
NDIsNiArNDQyLDkgQEAgc3RydWN0IGNvZGVjX3ZwOSB7CiAJc3RydWN0IHRhc2tfc3RydWN0ICpz
cmNfY2hhbmdlX3Rhc2s7CiAJYm9vbCByZXN1bWVfbm93OwogCisJLyogVGhlIGRlY29kZXIgaXMg
cGF1c2VkIHVudGlsIGEgQ0FQVFVSRSBidWZmZXIgaXMgZnJlZSAqLworCWJvb2wgd2FpdF9idWY7
CisKIAkvKiBDb21tb24gcGFydCB3aXRoIHRoZSBIRVZDIGRlY29kZXIgKi8KIAlzdHJ1Y3QgY29k
ZWNfaGV2Y19jb21tb24gY29tbW9uOwogCkBAIC02ODUsNiArNjg4LDkgQEAgc3RhdGljIHZvaWQg
Y29kZWNfdnA5X2ZsdXNoX291dHB1dChzdHJ1Y3QgYW12ZGVjX3Nlc3Npb24gKnNlc3MpCiAJCWxp
c3RfZGVsKCZ0bXAtPmxpc3QpOwogCQlrZnJlZSh0bXApOwogCX0KKworCS8qIFRoZSByZWZlcmVu
Y2VzIGFyZSBnb25lOiBkbyBub3Qgc3RhcnQgdGhlIHBpY3R1cmUgdGhhdCB3YWl0cyAqLworCXZw
OS0+d2FpdF9idWYgPSBmYWxzZTsKIAltdXRleF91bmxvY2soJnZwOS0+bG9jayk7CiB9CiAKQEAg
LTEyMTgsNyArMTIyNCw3IEBAIHN0YXRpYyBzdHJ1Y3QgdnA5X2ZyYW1lICpjb2RlY192cDlfZ2V0
X25ld19mcmFtZShzdHJ1Y3QgYW12ZGVjX3Nlc3Npb24gKnNlc3MpCiAJfQogCiAJaWYgKCF2YnVm
KSB7Ci0JCWRldl9lcnIoc2Vzcy0+Y29yZS0+ZGV2LCAiTm8gZHN0IGJ1ZmZlciBhdmFpbGFibGVc
biIpOworCQlkZXZfZGJnKHNlc3MtPmNvcmUtPmRldiwgIk5vIGRzdCBidWZmZXIgYXZhaWxhYmxl
XG4iKTsKIAkJa2ZyZWUobmV3X2ZyYW1lKTsKIAkJcmV0dXJuIE5VTEw7CiAJfQpAQCAtMTI4MCw2
ICsxMjg2LDcgQEAgc3RhdGljIHZvaWQgY29kZWNfdnA5X3Byb2Nlc3NfZnJhbWUoc3RydWN0IGFt
dmRlY19zZXNzaW9uICpzZXNzKQogCQljb2RlY192cDlfcm1fbm9zaG93X2ZyYW1lKHNlc3MpOwog
CiAJdnA5LT5jdXJfZnJhbWUgPSBjb2RlY192cDlfZ2V0X25ld19mcmFtZShzZXNzKTsKKwl2cDkt
PndhaXRfYnVmID0gIXZwOS0+Y3VyX2ZyYW1lOwogCWlmICghdnA5LT5jdXJfZnJhbWUpCiAJCXJl
dHVybjsKIApAQCAtMjIzNiw2ICsyMjQzLDE2IEBAIHN0YXRpYyBpcnFyZXR1cm5fdCBjb2RlY192
cDlfaXNyKHN0cnVjdCBhbXZkZWNfc2Vzc2lvbiAqc2VzcykKIAlyZXR1cm4gSVJRX1dBS0VfVEhS
RUFEOwogfQogCitzdGF0aWMgdm9pZCBjb2RlY192cDlfZHN0X2J1Zl9xdWV1ZWQoc3RydWN0IGFt
dmRlY19zZXNzaW9uICpzZXNzKQoreworCXN0cnVjdCBjb2RlY192cDkgKnZwOSA9IHNlc3MtPnBy
aXY7CisKKwltdXRleF9sb2NrKCZ2cDktPmxvY2spOworCWlmICh2cDktPndhaXRfYnVmKQorCQlj
b2RlY192cDlfcHJvY2Vzc19mcmFtZShzZXNzKTsKKwltdXRleF91bmxvY2soJnZwOS0+bG9jayk7
Cit9CisKIHN0cnVjdCBhbXZkZWNfY29kZWNfb3BzIGNvZGVjX3ZwOV9vcHMgPSB7CiAJLnN0YXJ0
ID0gY29kZWNfdnA5X3N0YXJ0LAogCS5zdG9wID0gY29kZWNfdnA5X3N0b3AsCkBAIC0yMjQ0LDQg
KzIyNjEsNSBAQCBzdHJ1Y3QgYW12ZGVjX2NvZGVjX29wcyBjb2RlY192cDlfb3BzID0gewogCS5u
dW1fcGVuZGluZ19idWZzID0gY29kZWNfdnA5X251bV9wZW5kaW5nX2J1ZnMsCiAJLmRyYWluID0g
Y29kZWNfdnA5X2ZsdXNoX291dHB1dCwKIAkucmVzdW1lID0gY29kZWNfdnA5X3Jlc3VtZSwKKwku
ZHN0X2J1Zl9xdWV1ZWQgPSBjb2RlY192cDlfZHN0X2J1Zl9xdWV1ZWQsCiB9OwpkaWZmIC0tZ2l0
IGEvZHJpdmVycy9zdGFnaW5nL21lZGlhL21lc29uL3ZkZWMvZXNwYXJzZXIuYyBiL2RyaXZlcnMv
c3RhZ2luZy9tZWRpYS9tZXNvbi92ZGVjL2VzcGFyc2VyLmMKaW5kZXggNDYzMjM0NmYwLi40YTNh
ODkyZWMgMTAwNjQ0Ci0tLSBhL2RyaXZlcnMvc3RhZ2luZy9tZWRpYS9tZXNvbi92ZGVjL2VzcGFy
c2VyLmMKKysrIGIvZHJpdmVycy9zdGFnaW5nL21lZGlhL21lc29uL3ZkZWMvZXNwYXJzZXIuYwpA
QCAtMzAzLDEwICszMDMsNiBAQCBlc3BhcnNlcl9xdWV1ZShzdHJ1Y3QgYW12ZGVjX3Nlc3Npb24g
KnNlc3MsIHN0cnVjdCB2YjJfdjRsMl9idWZmZXIgKnZidWYpCiAJLyoKIAkgKiBXaGVuIG1heCBy
ZWYgZnJhbWUgaXMgaGVsZCBieSBWUDksIHRoaXMgc2hvdWxkIGJlIC09IDMgdG8gcHJldmVudCBh
CiAJICogc2hvcnRhZ2Ugb2YgQ0FQVFVSRSBidWZmZXJzIG9uIHRoZSBkZWNvZGVyIHNpZGUuCi0J
ICogRm9yIHRoZSBmdXR1cmUsIGEgZ29vZCBlbmhhbmNlbWVudCBvZiB0aGUgd2F5IHRoaXMgaXMg
aGFuZGxlZCBjb3VsZAotCSAqIGJlIHRvIG5vdGlmeSBuZXcgY2FwdHVyZSBidWZmZXJzIHRvIHRo
ZSBkZWNvZGluZyBtb2R1bGVzLCBzbyB0aGF0Ci0JICogdGhleSBjb3VsZCBwYXVzZSB3aGVuIHRo
ZXJlIGlzIG5vIGNhcHR1cmUgYnVmZmVyIGF2YWlsYWJsZSBhbmQKLQkgKiByZXN1bWUgb24gdGhp
cyBub3RpZmljYXRpb24uCiAJICovCiAJaWYgKHNlc3MtPmZtdF9vdXQtPnBpeGZtdCA9PSBWNEwy
X1BJWF9GTVRfVlA5KSB7CiAJCWlmIChjb2RlY19vcHMtPm51bV9wZW5kaW5nX2J1ZnMpCkBAIC0z
NzQsOCArMzcwLDEzIEBAIHZvaWQgZXNwYXJzZXJfcXVldWVfYWxsX3NyYyhzdHJ1Y3Qgd29ya19z
dHJ1Y3QgKndvcmspCiAJc3RydWN0IHY0bDJfbTJtX2J1ZmZlciAqYnVmLCAqbjsKIAlzdHJ1Y3Qg
YW12ZGVjX3Nlc3Npb24gKnNlc3MgPQogCQljb250YWluZXJfb2Yod29yaywgc3RydWN0IGFtdmRl
Y19zZXNzaW9uLCBlc3BhcnNlcl9xdWV1ZV93b3JrKTsKKwlzdHJ1Y3QgYW12ZGVjX2NvZGVjX29w
cyAqY29kZWNfb3BzOwogCiAJbXV0ZXhfbG9jaygmc2Vzcy0+bG9jayk7CisJY29kZWNfb3BzID0g
c2Vzcy0+Zm10X291dC0+Y29kZWNfb3BzOworCWlmIChzZXNzLT5wcml2ICYmIGNvZGVjX29wcy0+
ZHN0X2J1Zl9xdWV1ZWQpCisJCWNvZGVjX29wcy0+ZHN0X2J1Zl9xdWV1ZWQoc2Vzcyk7CisKIAl2
NGwyX20ybV9mb3JfZWFjaF9zcmNfYnVmX3NhZmUoc2Vzcy0+bTJtX2N0eCwgYnVmLCBuKSB7CiAJ
CWlmIChzZXNzLT5zaG91bGRfc3RvcCkKIAkJCWJyZWFrOwpkaWZmIC0tZ2l0IGEvZHJpdmVycy9z
dGFnaW5nL21lZGlhL21lc29uL3ZkZWMvdmRlYy5oIGIvZHJpdmVycy9zdGFnaW5nL21lZGlhL21l
c29uL3ZkZWMvdmRlYy5oCmluZGV4IDlhZjUxZGE3Ni4uOTc4YzVkMjEyIDEwMDY0NAotLS0gYS9k
cml2ZXJzL3N0YWdpbmcvbWVkaWEvbWVzb24vdmRlYy92ZGVjLmgKKysrIGIvZHJpdmVycy9zdGFn
aW5nL21lZGlhL21lc29uL3ZkZWMvdmRlYy5oCkBAIC0xMjIsNiArMTIyLDcgQEAgc3RydWN0IGFt
dmRlY19vcHMgewogICoJICAgICBpbiBwYWlyIHdpdGggQGNhbl9yZWN5Y2xlCiAgKiBAZHJhaW46
IG9wdGlvbmFsIGNhbGwgaWYgdGhlIGNvZGVjIGhhcyBhIGN1c3RvbSB3YXkgb2YgZHJhaW5pbmcK
ICAqIEByZXN1bWU6IG9wdGlvbmFsIGNhbGwgdG8gcmVzdW1lIGFmdGVyIGEgcmVzb2x1dGlvbiBj
aGFuZ2UKKyAqIEBkc3RfYnVmX3F1ZXVlZDogb3B0aW9uYWwgY2FsbCB0byBnbyBvbiBpZiB0aGUg
ZGVjb2RlciBsYWNrZWQgYSBkc3QgYnVmZmVyCiAgKiBAZW9zX3NlcXVlbmNlOiBvcHRpb25hbCBj
YWxsIHRvIGdldCBhbiBlbmQgc2VxdWVuY2UgdG8gc2VuZCB0byBlc3BhcnNlcgogICoJCSAgZm9y
IGZsdXNoLiBNdXR1YWxseSBleGNsdXNpdmUgd2l0aCBAZHJhaW4uCiAgKiBAaXNyOiBtYW5kYXRv
cnkgY2FsbCB3aGVuIHRoZSBJU1IgdHJpZ2dlcnMKQEAgLTEzNyw2ICsxMzgsNyBAQCBzdHJ1Y3Qg
YW12ZGVjX2NvZGVjX29wcyB7CiAJdm9pZCAoKnJlY3ljbGUpKHN0cnVjdCBhbXZkZWNfY29yZSAq
Y29yZSwgdTMyIGJ1Zl9pZHgpOwogCXZvaWQgKCpkcmFpbikoc3RydWN0IGFtdmRlY19zZXNzaW9u
ICpzZXNzKTsKIAl2b2lkICgqcmVzdW1lKShzdHJ1Y3QgYW12ZGVjX3Nlc3Npb24gKnNlc3MpOwor
CXZvaWQgKCpkc3RfYnVmX3F1ZXVlZCkoc3RydWN0IGFtdmRlY19zZXNzaW9uICpzZXNzKTsKIAlj
b25zdCB1OCAqICgqZW9zX3NlcXVlbmNlKSh1MzIgKmxlbik7CiAJaXJxcmV0dXJuX3QgKCppc3Ip
KHN0cnVjdCBhbXZkZWNfc2Vzc2lvbiAqc2Vzcyk7CiAJaXJxcmV0dXJuX3QgKCp0aHJlYWRlZF9p
c3IpKHN0cnVjdCBhbXZkZWNfc2Vzc2lvbiAqc2Vzcyk7Ci0tIAoyLjQzLjAKCgpfX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpsaW51eC1hbWxvZ2ljIG1haWxp
bmcgbGlzdApsaW51eC1hbWxvZ2ljQGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0cDovL2xpc3RzLmlu
ZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1hbWxvZ2ljCg==
