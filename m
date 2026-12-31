Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6344E606A31F
	for <linux-amlogic@archiver.kernel.org>; Thu, 31 Dec 2026 17:43:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=m8on1jGY;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ENmXL5Au
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Cc:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:To
	:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=iGIGR7RoZrd6SND/hIUbZPJhyydb2CbEGhDcf5CR8J0=; b=m8on1jGYilWegaLfErEVd8tTjN
	8fBc6vk0oYBedntWmSpginwNG0qw+f2U2K+hy4KIjyfkmXtDJ2vCYPBf2FdLnRyvSXWeQgib6OBeM
	brPeO3TwLuhpPFtkrodzlwkFB/oZQWudUVfmkVpxYL2iJ+FPiJ4rYSG3AmtffrPvW0tUcA+QOBJ5j
	SawINqIuCNEiOc1WnC/UiRk3FWDsAaW2Zvss0w9aesXHw6PP7Lt4pvlf0a8HzM2QQxSQlcNCyFBVG
	CkesZcrTjqmX36kwjwdbVoozOWjHqroOdz4LTbzWbC3aw7C0hjMuMR683jOXrTsUSNEtEBnydV60N
	+2WyxB4Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjKBl-00000000MOc-0x5p;
	Thu, 31 Dec 2026 17:43:45 +0000
Received: from mail-wr1-x42d.google.com ([2a00:1450:4864:20::42d])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjKBi-00000000MNh-1V33
	for linux-amlogic@lists.infradead.org;
	Thu, 31 Dec 2026 17:43:43 +0000
Received: by mail-wr1-x42d.google.com with SMTP id ffacd0b85a97d-4efa6ffc0efso4520866f8f.0
        for <linux-amlogic@lists.infradead.org>; Thu, 31 Dec 2026 09:43:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798739020; x=1799343820; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZGA1boMpqP0NaClrTcbssstQvXzve+ebzKLcrAi0GhY=;
        b=ENmXL5AuLGnQXOSxSgNaqV4M6qiGXhiLGjKCCPZC8hHGQCj5k2j7qhgQNjrnrSpbGc
         6HV+JY3pHBfoK3ig9E8HHezfXBN562NtfmIFa8cQ8RX1igz5NnUE3q4WZMCBpUN4XTcK
         eAtqf2CdMdCUaFaJtPm2G8ik0+LUYX6fLqs+Bxk5jcGIYsfjwLdh+QMKgt2Gq1NmiLcY
         pdYjmRwAgR+wRltosNdny9ikZxQ1IUNQHT5TuxM8k+VqzlkAhsFHTwZXuC+yLLp3as0g
         NIE9Z30V5xOpUZbk71s52a5cxrubJh8cieHVDlQbtViBu+DXUSsWwaDMvpIermmMe8NQ
         c7nQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798739020; x=1799343820;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ZGA1boMpqP0NaClrTcbssstQvXzve+ebzKLcrAi0GhY=;
        b=AUMv+jnlyz2dpwoDjF4RndtoUmtYFK8XaiQVW2H7rt23Qo+qDZieeQUX1+CZQNk9w4
         g0Ryi3CDbFjPcyDnS3A9fRIqZKKViZbhn89rVD2I34ZGAFgeJYrJOIBt92BQ7bivGjGx
         ufKi+rLvni9z0FIyS+eZkRIBlkd5YT7JOgJwD9Qf98454+5/hwYxh5dQqFaK4Kdobxx+
         XH26Kb3pD0CC4JDLReiglUhJEjgYVLGwzxDcTiZZUtzA2uljJrakB8OAyIOev5MIkqts
         1Ae+9EuDMvgDoXQTIywFV9o2+uYeuNN+ndHgcu7EOisdSqb11P4E8u6Dp07fkaEDcRQj
         c0IA==
X-Forwarded-Encrypted: i=1; AL+hErFaAsFqKpXuQF+leTunboiJroXAvTeA+OpD8tFLp4Vm6DVAgilDTc6lPc9wSepYWeJtRZfFY6ITYMQlS+OI@lists.infradead.org
X-Gm-Message-State: AB4q+uF+63OUDjpN8obgKtb+3NRIL6b4btTmWsQZMaj+GJ/H7RcVttD4
	wSTI2erZ6YyF6dLAd+MbXmASyj7s7SbzHv19aq3v8W2QeS/UEaxk4h2m
X-Gm-Gg: AZFdTZdDys3DWT3M0UR15iiHf2D6LQAK1p+jW8a0cFZjG8IESASt48dcHgaHIUbfwcZ
	SXt4mcpzuC39bWDPNFbz2oyIO8zTmKhGfkLJvmMnH2wdgn8dZ0WuJGgAXVtcuqEfbbc8CV/C6Nd
	uVsDTpsO30Pr0AQN1Xhr0z9NQDJReCGBUO4pNMuu/RiwyyU/NYQD8MlBcenxGuRtPa2mHQime5X
	Ti8qD64F12NgOmVDBGuIkxTo4ZLDF27uA4l6kztIIWi22rQdSAzsU6idvMnLScewVRW1Fly0biu
	+mjuc7JKjbVVcXAeFyvfwWJSfhkDgukV7N1eV9YWIqqr3ng4EV4BUqHa+sy77/k5qs8oMDRAk/i
	FSI8oilacBOUTRB4N8hMJOAxI5rZpieOSfNRqyCjvHSspARGo8Dr4eTfeuECiHpD1sh2E6RH1N6
	pARYbbCFjEUuP/6GpmrN39rZs/Yb0g9Qr8WjuQ5XrEoj3nKR6FG36sWkcuj7lk1URVK6TQFIP31
	P5LXNeO3Y/FDviWnT+Q9/VfAq6PP9ZHPoHVXwNFY5tg9ESA9KuBxg+6IGLEpHzr2j4r1UgHcPmz
	/8a4zukgOIVmK+KrBu8Lbk0RAXL16zf6XCFlRSqjKg22KQEjWqtcrEeDaGpSp8ZbHN24eFirYtv
	JuFpezI3xr0FcwNmBUgo=
X-Received: by 2002:a05:600c:1d04:b0:4bf:41d3:7491 with SMTP id 5b1f17b1804b1-4bf41d37500mr122799675e9.11.1798739020417;
        Thu, 31 Dec 2026 09:43:40 -0800 (PST)
Received: from DESKTOP-OSK5VOE ([2a01:e0a:d10:7e20:200c:fdec:fc4d:f3db])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bf4a7bb2dcsm13669065e9.2.2026.12.31.09.43.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 09:43:40 -0800 (PST)
From: =?UTF-8?q?St=C3=A9phane=20ANCELOT?= <sancelot88@gmail.com>
To: linux-media@vger.kernel.org
Subject: [PATCH] media: meson: vdec: keep the IRQ off while a session is torn down
Date: Thu, 31 Dec 2026 18:43:19 +0100
Message-ID: <20261231174319.1579-1-sancelot88@gmail.com>
X-Mailer: git-send-email 2.53.0.windows.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261231_094342_426071_8CAFB9B4 
X-CRM114-Status: GOOD (  21.30  )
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

dmRlY19wb3dlcm9mZigpIHdhaXRzIGZvciA1MCBtcyB3aXRob3V0IGFuIElSUSwgdGhlbiB0aGUg
Y29kZWMgYW5kIGl0cwpidWZmZXJzIGFyZSBmcmVlZC4gTm90aGluZyBzdG9wcyBhbiBJUlEgZnJv
bSBjb21pbmcgYWZ0ZXIgdGhhdCB3YWl0LiBJdHMKdGhyZWFkIHRoZW4gd29ya3Mgb24gYSBjb2Rl
YyB0aGF0IGlzIGJlaW5nIGZyZWVkOiBpdCBjYW4gdGFrZSBhIENBUFRVUkUKYnVmZmVyIGFmdGVy
IHRoZSBsYXN0IGRyYWluIGFuZCByZWFkIHNlc3MtPnByaXYgb25jZSBpdCBpcyBOVUxMLiBXaXRo
IGFuCkhFVkMgc3RyZWFtIHN0b3BwZWQgcmlnaHQgYWZ0ZXIgYSBzZWVrOgoKICB2aWRlb2J1ZjJf
Y29tbW9uOiBkcml2ZXIgYnVnOiBzdG9wX3N0cmVhbWluZyBvcGVyYXRpb24gaXMgbGVhdmluZyBi
dWZmZXIgNiBpbiBhY3RpdmUgc3RhdGUKICBVbmFibGUgdG8gaGFuZGxlIGtlcm5lbCByZWFkIGZy
b20gdW5yZWFkYWJsZSBtZW1vcnkgYXQgdmlydHVhbCBhZGRyZXNzIDAwMDAwMDAwMDAwMDA0OTAK
CjB4NDkwIGlzIHRoZSBvZmZzZXQgb2YgYSBsaXN0IGhlYWQgaW4gdGhlIHByaXZhdGUgZGF0YSBv
ZiB0aGUgY29kZWMuCgpEaXNhYmxlIHRoZSBJUlEgYWZ0ZXIgdGhlIHdhaXQsIHdoaWNoIGFsc28g
d2FpdHMgZm9yIGEgcnVubmluZyB0aHJlYWQsIGFuZAplbmFibGUgaXQgYWdhaW4gb25jZSB0aGVy
ZSBpcyBubyBzZXNzaW9uLiBBbiBJUlEgcmFpc2VkIGluIGJldHdlZW4gaXMKZGVsaXZlcmVkIGF0
IHRoYXQgcG9pbnQ6IGlnbm9yZSBpdCB3aGVuIHRoZXJlIGlzIG5vIHNlc3Npb24uCgpUaGUgYnVn
IHdhcyBmb3VuZCBieSBhIHBsYXllciBzdHJlc3MgdGVzdCBvbiBhIFg5NiBNaW5pIChBbWxvZ2lj
IFM5MDVXKS4KVGhlIGFuYWx5c2lzLCB0aGUgcGF0Y2ggYW5kIHRoaXMgdGV4dCB3ZXJlIHdyaXR0
ZW4gd2l0aCBhbiBBSSBhc3Npc3RhbnQKKENsYXVkZSBDb2RlKS4KCkZpeGVzOiAzZTdmNTFiZDk2
MDcgKCJtZWRpYTogbWVzb246IGFkZCB2NGwyIG0ybSB2aWRlbyBkZWNvZGVyIGRyaXZlciIpClNp
Z25lZC1vZmYtYnk6IFN0w6lwaGFuZSBBTkNFTE9UIDxzYW5jZWxvdDg4QGdtYWlsLmNvbT4KLS0t
CgpOb3RlczoKICAgIFRoZSBvb3BzIHdhcyBzZWVuIG9uY2UsIGFmdGVyIGFib3V0IDMwIG1pbiBv
ZiBhIHN0cmVzcyBydW4sIG9uIDYuMTIuMTIyIHdpdGgKICAgIGxvY2FsIG1lc29uLXZkZWMgcGF0
Y2hlczogc2VlayBmaXhlcyBhbmQgdGhlIEhFVkMgY29kZWMsIHdoaWNoIGlzIG5vdCBpbgogICAg
bWFpbmxpbmUuIFRoZSB0ZWFyZG93biBhbmQgdGhlIElSUSBoYW5kbGVycyBhcmUgdGhlIHNhbWUg
aW4gbWFpbmxpbmUsIGFuZAogICAgdGhlIFZQOSBjb2RlYyB1c2VzIGl0cyBwcml2YXRlIGRhdGEg
aW4gdGhlIElSUSB0aHJlYWQgaW4gdGhlIHNhbWUgd2F5LCBidXQgSQogICAgaGF2ZSBub3Qgc2Vl
biB0aGlzIG9vcHMgd2l0aCBhIG1haW5saW5lIGNvZGVjLgogICAgCiAgICBXaXRoIHRoZSBzYW1l
IGNoYW5nZSBvbiA2LjEyLjEyMiwgOTIgSEVWQyBzdHJlYW1zICgxMDgwcCBhbmQgMjE2MHApIHN0
b3BwZWQKICAgIDAgdG8gNjAwIG1zIGFmdGVyIGEgc2VlayBnYXZlIG5vIG9vcHMuIEFuIGFkZGVk
IG1lc3NhZ2Ugc2hvd2VkIHRoYXQgYW4gSVJRCiAgICB3YXMgaWdub3JlZCBmb3IgbGFjayBvZiBh
IHNlc3Npb24gMiB0aW1lcy4gSSBkaWQgbm90IHJlcHJvZHVjZSB0aGUgb29wcyB3aXRoCiAgICB0
aGlzIHRlc3QgYmVmb3JlIHRoZSBjaGFuZ2UuCiAgICAKICAgIE9uIG1haW5saW5lIChmNjkwMzVj
ODFkNzQpLCBpdCB3YXMgb25seSBidWlsdCwgZm9yIGFybTY0IHdpdGggVz0xIGFuZCBubwogICAg
d2FybmluZy4gSXQgd2FzIG5vdCBydW4gdGhlcmUuCiAgICAKICAgIFBhdGNoIDA0LzE5IG9mIEFu
YW5kIE1vb24ncyBzZXJpZXMgY292ZXJzIHRoZSBzYW1lIHJhY2UsIGJ1dCBjYWxscwogICAgc3lu
Y2hyb25pemVfaXJxKCkgYmVmb3JlIHZkZWNfcG93ZXJvZmYoKSwgc28gYW4gSVJRIGNhbiBzdGls
bCBjb21lIGFmdGVyIGl0OgogICAgaHR0cHM6Ly9sb3JlLmtlcm5lbC5vcmcvbGludXgtbWVkaWEv
MjAyNjA3MTMxMjA4NDAuMTc0MjctNS1saW51eC5hbW9vbkBnbWFpbC5jb20vCiAgICBUaGlzIHBh
dGNoIGlzIGluZGVwZW5kZW50IG9mIHRoYXQgc2VyaWVzLCBhbmQgc21hbGwgZW5vdWdoIHRvIGdv
IGluIGZpcnN0LgogICAgQW5hbmQsIGZlZWwgZnJlZSB0byB0YWtlIGl0IGludG8geW91ciBzZXJp
ZXMgaW5zdGVhZC4KCiBkcml2ZXJzL3N0YWdpbmcvbWVkaWEvbWVzb24vdmRlYy92ZGVjLmMgfCAx
NiArKysrKysrKysrKysrKysrCiBkcml2ZXJzL3N0YWdpbmcvbWVkaWEvbWVzb24vdmRlYy92ZGVj
LmggfCAgMiArKwogMiBmaWxlcyBjaGFuZ2VkLCAxOCBpbnNlcnRpb25zKCspCgpkaWZmIC0tZ2l0
IGEvZHJpdmVycy9zdGFnaW5nL21lZGlhL21lc29uL3ZkZWMvdmRlYy5jIGIvZHJpdmVycy9zdGFn
aW5nL21lZGlhL21lc29uL3ZkZWMvdmRlYy5jCmluZGV4IGM3Yzc1NWVhOS4uMWUwYzcxZDRlIDEw
MDY0NAotLS0gYS9kcml2ZXJzL3N0YWdpbmcvbWVkaWEvbWVzb24vdmRlYy92ZGVjLmMKKysrIGIv
ZHJpdmVycy9zdGFnaW5nL21lZGlhL21lc29uL3ZkZWMvdmRlYy5jCkBAIC0xMTksNiArMTE5LDEz
IEBAIHN0YXRpYyB2b2lkIHZkZWNfcG93ZXJvZmYoc3RydWN0IGFtdmRlY19zZXNzaW9uICpzZXNz
KQogCiAJc2Vzcy0+c2hvdWxkX3N0b3AgPSAxOwogCXZkZWNfd2FpdF9pbmFjdGl2ZShzZXNzKTsK
KworCS8qCisJICogQW4gSVJRIGNhbiBzdGlsbCBjb21lLiBJdHMgdGhyZWFkIHdvdWxkIHJ1biBv
biB3aGF0IGlzIGZyZWVkIGZyb20KKwkgKiBoZXJlIG9uOiB3YWl0IGZvciBpdCwgYW5kIGtlZXAg
dGhlIElSUSBvZmYgdW50aWwgdGhlcmUgaXMgbm8gc2Vzc2lvbi4KKwkgKi8KKwlkaXNhYmxlX2ly
cShzZXNzLT5jb3JlLT52ZGVjX2lycSk7CisKIAlpZiAoY29kZWNfb3BzLT5kcmFpbikKIAkJY29k
ZWNfb3BzLT5kcmFpbihzZXNzKTsKIApAQCAtNDE3LDYgKzQyNCw3IEBAIHN0YXRpYyB2b2lkIHZk
ZWNfc3RvcF9zdHJlYW1pbmcoc3RydWN0IHZiMl9xdWV1ZSAqcSkKIAkJc2Vzcy0+cHJpdiA9IE5V
TEw7CiAJCWNvcmUtPmN1cl9zZXNzID0gTlVMTDsKIAkJc2Vzcy0+c3RhdHVzID0gU1RBVFVTX1NU
T1BQRUQ7CisJCWVuYWJsZV9pcnEoY29yZS0+dmRlY19pcnEpOwogCX0KIAogCWlmIChxLT50eXBl
ID09IFY0TDJfQlVGX1RZUEVfVklERU9fT1VUUFVUX01QTEFORSkgewpAQCAtOTUzLDYgKzk2MSwx
MCBAQCBzdGF0aWMgaXJxcmV0dXJuX3QgdmRlY19pc3IoaW50IGlycSwgdm9pZCAqZGF0YSkKIAlz
dHJ1Y3QgYW12ZGVjX2NvcmUgKmNvcmUgPSBkYXRhOwogCXN0cnVjdCBhbXZkZWNfc2Vzc2lvbiAq
c2VzcyA9IGNvcmUtPmN1cl9zZXNzOwogCisJLyogUmFpc2VkIHdoaWxlIHRoZSBkZWNvZGVyIHdh
cyBiZWluZyBzdG9wcGVkICovCisJaWYgKCFzZXNzKQorCQlyZXR1cm4gSVJRX0hBTkRMRUQ7CisK
IAlzZXNzLT5sYXN0X2lycV9qaWZmaWVzID0gZ2V0X2ppZmZpZXNfNjQoKTsKIAogCXJldHVybiBz
ZXNzLT5mbXRfb3V0LT5jb2RlY19vcHMtPmlzcihzZXNzKTsKQEAgLTk2Myw2ICs5NzUsOSBAQCBz
dGF0aWMgaXJxcmV0dXJuX3QgdmRlY190aHJlYWRlZF9pc3IoaW50IGlycSwgdm9pZCAqZGF0YSkK
IAlzdHJ1Y3QgYW12ZGVjX2NvcmUgKmNvcmUgPSBkYXRhOwogCXN0cnVjdCBhbXZkZWNfc2Vzc2lv
biAqc2VzcyA9IGNvcmUtPmN1cl9zZXNzOwogCisJaWYgKCFzZXNzKQorCQlyZXR1cm4gSVJRX0hB
TkRMRUQ7CisKIAlyZXR1cm4gc2Vzcy0+Zm10X291dC0+Y29kZWNfb3BzLT50aHJlYWRlZF9pc3Io
c2Vzcyk7CiB9CiAKQEAgLTEwNDgsNiArMTA2Myw3IEBAIHN0YXRpYyBpbnQgdmRlY19wcm9iZShz
dHJ1Y3QgcGxhdGZvcm1fZGV2aWNlICpwZGV2KQogCWlycSA9IHBsYXRmb3JtX2dldF9pcnFfYnlu
YW1lKHBkZXYsICJ2ZGVjIik7CiAJaWYgKGlycSA8IDApCiAJCXJldHVybiBpcnE7CisJY29yZS0+
dmRlY19pcnEgPSBpcnE7CiAKIAlyZXQgPSBkZXZtX3JlcXVlc3RfdGhyZWFkZWRfaXJxKGNvcmUt
PmRldiwgaXJxLCB2ZGVjX2lzciwKIAkJCQkJdmRlY190aHJlYWRlZF9pc3IsIElSUUZfT05FU0hP
VCwKZGlmZiAtLWdpdCBhL2RyaXZlcnMvc3RhZ2luZy9tZWRpYS9tZXNvbi92ZGVjL3ZkZWMuaCBi
L2RyaXZlcnMvc3RhZ2luZy9tZWRpYS9tZXNvbi92ZGVjL3ZkZWMuaAppbmRleCA3YTVkOGU4NzEu
LjBhMDBlNzU3MiAxMDA2NDQKLS0tIGEvZHJpdmVycy9zdGFnaW5nL21lZGlhL21lc29uL3ZkZWMv
dmRlYy5oCisrKyBiL2RyaXZlcnMvc3RhZ2luZy9tZWRpYS9tZXNvbi92ZGVjL3ZkZWMuaApAQCAt
NjYsNiArNjYsNyBAQCBzdHJ1Y3QgYW12ZGVjX3Nlc3Npb247CiAgKiBAdjRsMl9kZXY6IHY0bDIg
ZGV2aWNlCiAgKiBAY3VyX3Nlc3M6IGN1cnJlbnQgZGVjb2Rpbmcgc2Vzc2lvbgogICogQGxvY2s6
IHZpZGVvIGRldmljZSBsb2NrCisgKiBAdmRlY19pcnE6IGRlY29kZXIgaW50ZXJydXB0LCBvZmYg
d2hpbGUgYSBzZXNzaW9uIGlzIHRvcm4gZG93bgogICovCiBzdHJ1Y3QgYW12ZGVjX2NvcmUgewog
CXZvaWQgX19pb21lbSAqZG9zX2Jhc2U7CkBAIC05MSw2ICs5Miw3IEBAIHN0cnVjdCBhbXZkZWNf
Y29yZSB7CiAKIAlzdHJ1Y3QgYW12ZGVjX3Nlc3Npb24gKmN1cl9zZXNzOwogCXN0cnVjdCBtdXRl
eCBsb2NrOworCWludCB2ZGVjX2lycTsKIH07CiAKIC8qKgoKYmFzZS1jb21taXQ6IGY2OTAzNWM4
MWQ3NDM1NzQwMTUyMmI3ZTQyNzVmYTZkN2Y0ODJhODUKLS0gCjIuNDMuMAoKCl9fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCmxpbnV4LWFtbG9naWMgbWFpbGlu
ZyBsaXN0CmxpbnV4LWFtbG9naWNAbGlzdHMuaW5mcmFkZWFkLm9yZwpodHRwOi8vbGlzdHMuaW5m
cmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LWFtbG9naWMK
