Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C675606A31F
	for <linux-amlogic@archiver.kernel.org>; Fri,  1 Jan 2027 17:48:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=cEy4v0gR;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PCaQVK/u
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Cc:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=arBfoQJWpKzNmm6u300tCdgw+3uUEo97MfXG4DHX7rA=; b=cEy4v0gRl3yfIpfZ/pilmq3d7S
	tZMY9nDRlRJlc15q1d63bX1256rkVoWqGu5tepWykctSGIkrBK/MuJTRi/OPEaWJCkYTU/nkoRMC5
	9nvM5M5+CavErSZodFXLam8sDmEGGPs+OmOlP1xDaBG3HsssamZ2H2igFNABPkH055LiGhZ5PIfoQ
	/YxuNDH9ws8ukHSFomrpvFwp7F/qpcGKQUlSO2j7hP5vRdj9GR17tagCv8WS4HEVC2cblV3Eegy37
	2KVnKvQJ0mg+kkavf+lAP7JsX25DSLKGKvVK50pbyae5r8ltsYIFHITYjp5EqAtgwJnMJE+rXdYL5
	Io+0gcLA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjgkI-00000001k1e-3u3r;
	Fri, 01 Jan 2027 17:48:54 +0000
Received: from mail-wm1-x32a.google.com ([2a00:1450:4864:20::32a])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjgjL-00000001jVf-3Epj
	for linux-amlogic@lists.infradead.org;
	Fri, 01 Jan 2027 17:48:11 +0000
Received: by mail-wm1-x32a.google.com with SMTP id 5b1f17b1804b1-4bdb24bdafbso62660985e9.0
        for <linux-amlogic@lists.infradead.org>; Fri, 01 Jan 2027 09:47:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798825655; x=1799430455; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=TU0NIg9kxMoNGa+T51WWoMH/8XqPtYzwMvBf/V21FtA=;
        b=PCaQVK/upmx9tknStB98IBvh3LhdwkX0FrFyFxi4vkYx9aVX0tZpzG+hA/nITJf+BA
         Wlvk7WRjqCuPIl/2wOi+GlGKA0PErBjS4aSNIbXbSeOJpYxHG4YJQaAkmrzCTSY/RBWq
         KccNvio9SKeHkCY1j267VVDemOc5eRwIPascFiyq2oGb7NcQgatdJsAZUkjTf6q8UJUM
         3czxhvOS9kJfXvScx4w99q2TLdkHAFGUUTNB6aQ8J3gkdKFcxpsRC3sxL0yiTdQUJWVO
         rDm/FJy7eWsug4lCbb8HbWJbdLOR/KI18ETXEKeafmLNj0OxotKXifS5wEheH+0FKxo/
         tufw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798825655; x=1799430455;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TU0NIg9kxMoNGa+T51WWoMH/8XqPtYzwMvBf/V21FtA=;
        b=KXkDUO2irHB8ljAJg4w4uwrkvh7nPpYTNlKewnIfSzrHN7v8Y44n1eRSmiKS/rO410
         +PO+xpyYW7b3VXRC+TE3Ie83Fctqk222D877cwPFevk91svUW8g23B7ZL5d2cuPm88A6
         p8h/cSn2r5VWBQcN67+6M7cnguG3cRB/zL/rGx8F/F8XM2/WtggZ1X/qqFCeMLtqAqKm
         Ug99Y0i5DPHbk8wN0wV+4ADjMvPtIgPKu9RiBmsVthqFjio5M2Xv/VXI0kni9wGXamjE
         lPm9Z7dIYK4SReIf2W1ZQHXlWEVab9m3dThMk3HWMJ5afvcl28rICIoDsYYwweyHx+8p
         Cv1A==
X-Forwarded-Encrypted: i=1; AL+hErErgQOxqWbihAbFa92DSwmiwtIZ8012+uljkF+eAMvrEL+Hs/WEDlQiCKMTljaBtBNzt9zHeHdDqFDpIbCP@lists.infradead.org
X-Gm-Message-State: AB4q+uGY6rIIGgT6UOqGYeTelw/F6hlqExt6/hkd8rnidbsBtNU0EsMW
	TPixby8PetFxmioZWT02LEAIUNJQMudRi5cN6l6hBrt37V39AuppJipM
X-Gm-Gg: AZFdTZc4rubvqquBn6QQPELsaV/2IRv9UxY/LtQ5ApVVgaFJUb7bMCrO6vsmAiPgHAT
	1RbjEFF8ZGk727QQvvQCi71RQ1XhSZSJRqzcgArfFUYhl0c+6CPWu8XyaRQqStmWpBkQK1vAVYQ
	Av3boICEcJZwPS0j84CksfrFa/EThSFG1aYDLleug1ZOjmaxkx6QtZllrW0LgNPqJE9qiELAOFr
	pSol3O+akHku3Gcfx6fodVYbhIPWcGWlZf4TnGyq0mWQq6JBtLObn64bWu+Bc77CLcQKR2ImNi9
	gZabO5eGsIi1mWBNHWcxZv9mfY8aL/V228/cC1gWP2SdK4KtoGrwKutSY8YN54HVqYqOxItiZSw
	Of++GXD7H7phWErIEn0VEjtWIfGF++O9qn8OVnC60HqzpmrmY3foh1WJyVfiF0fF4fNbpXiDzuI
	vH/1s5hyeU7IK0pKFHXI0+A4OTRsZMzM3b3IIp4ogcSBC0wFTdme1rdGPVXfhPVTHQOQXdZLYL6
	EGgdPtSqIZGI6GnX2UyNrr+x8LYa0iJ0eiEBcFcMo+lLHqKpDePwiaYdIg8djCM2W4sJ70DVRIY
	5j1FrBUJnzghcxNjlAlaEuX2GKMC3kUHbXDIVEZNOLr/81M8ClR0CeOP1i8byfjwP8m8fS2itsG
	QkQx1dWKExJH27ys0ko0=
X-Received: by 2002:a05:600c:3111:b0:4bc:1dce:fa57 with SMTP id 5b1f17b1804b1-4bdcf8c1317mr508411015e9.35.1798825655315;
        Fri, 01 Jan 2027 09:47:35 -0800 (PST)
Received: from DESKTOP-OSK5VOE ([2a01:e0a:d10:7e20:e1a8:a691:7fba:7056])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb0dd40a5sm945066925e9.1.2027.01.01.09.47.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 09:47:35 -0800 (PST)
From: =?UTF-8?q?St=C3=A9phane=20ANCELOT?= <sancelot88@gmail.com>
To: linux-media@vger.kernel.org
Subject: [PATCH 03/10] media: meson: vdec: resume if the CAPTURE buffers already fit
Date: Fri,  1 Jan 2027 18:46:52 +0100
Message-ID: <20270101174659.883-4-sancelot88@gmail.com>
X-Mailer: git-send-email 2.53.0.windows.1
In-Reply-To: <20270101174659.883-1-sancelot88@gmail.com>
References: <20270101174659.883-1-sancelot88@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20270101_094805_824703_00C34DA7 
X-CRM114-Status: GOOD (  15.65  )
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

VGhlIGZpcm13YXJlIGNhbiBwYXJzZSB0aGUgc3RyZWFtIGhlYWRlciBhZnRlciB1c2Vyc3BhY2Ug
YWxsb2NhdGVkIGl0cwpDQVBUVVJFIGJ1ZmZlcnMsIGJ1dCBiZWZvcmUgaXQgc3RhcnRzIHRoZSBx
dWV1ZS4gYW12ZGVjX3NyY19jaGFuZ2UoKSB0aGVuCmNsZWFycyBjaGFuZ2VkX2Zvcm1hdCBhbmQg
d2FpdHMgZm9yIG5ldyBidWZmZXJzLiBJZiB0aGUgb2xkIG9uZXMgZml0LAp1c2Vyc3BhY2UgaGFz
IG5vIHJlYXNvbiB0byBjaGFuZ2UgdGhlbTogU1RSRUFNT04gZG9lcyBub3QgcmVzdW1lIHRoZQpk
ZWNvZGVyLCBhbmQgbm8gcGljdHVyZSBldmVyIGNvbWVzLiBXaXRoIGZmbXBlZyB0aGlzIGhhcHBl
bnMgYXQgcmFuZG9tCndoZW4gYSB2aWRlbyBzdGFydHMuCgpSZW1lbWJlciB0aGUgcmVzb2x1dGlv
biB0aGUgYnVmZmVycyB3ZXJlIGFsbG9jYXRlZCBmb3IsIGFuZCByZXN1bWUgYXQKU1RSRUFNT04g
aWYgaXQgaXMgc3RpbGwgdGhlIHJpZ2h0IG9uZSBhbmQgdGhlcmUgYXJlIGVub3VnaCBvZiB0aGVt
LgoKVGhlIGFuYWx5c2lzLCB0aGUgcGF0Y2ggYW5kIHRoaXMgdGV4dCB3ZXJlIHdyaXR0ZW4gd2l0
aCBhbiBBSSBhc3Npc3RhbnQKKENsYXVkZSBDb2RlKS4KCkZpeGVzOiAzZTdmNTFiZDk2MDcgKCJt
ZWRpYTogbWVzb246IGFkZCB2NGwyIG0ybSB2aWRlbyBkZWNvZGVyIGRyaXZlciIpClNpZ25lZC1v
ZmYtYnk6IFN0w6lwaGFuZSBBTkNFTE9UIDxzYW5jZWxvdDg4QGdtYWlsLmNvbT4KLS0tCiBkcml2
ZXJzL3N0YWdpbmcvbWVkaWEvbWVzb24vdmRlYy92ZGVjLmMgfCAxNyArKysrKysrKysrKysrKysr
LQogZHJpdmVycy9zdGFnaW5nL21lZGlhL21lc29uL3ZkZWMvdmRlYy5oIHwgIDQgKysrKwogMiBm
aWxlcyBjaGFuZ2VkLCAyMCBpbnNlcnRpb25zKCspLCAxIGRlbGV0aW9uKC0pCgpkaWZmIC0tZ2l0
IGEvZHJpdmVycy9zdGFnaW5nL21lZGlhL21lc29uL3ZkZWMvdmRlYy5jIGIvZHJpdmVycy9zdGFn
aW5nL21lZGlhL21lc29uL3ZkZWMvdmRlYy5jCmluZGV4IGM3Yzc1NWVhOS4uN2M3YzgzMzFiIDEw
MDY0NAotLS0gYS9kcml2ZXJzL3N0YWdpbmcvbWVkaWEvbWVzb24vdmRlYy92ZGVjLmMKKysrIGIv
ZHJpdmVycy9zdGFnaW5nL21lZGlhL21lc29uL3ZkZWMvdmRlYy5jCkBAIC0yNTAsNiArMjUwLDgg
QEAgc3RhdGljIGludCB2ZGVjX3F1ZXVlX3NldHVwKHN0cnVjdCB2YjJfcXVldWUgKnEsIHVuc2ln
bmVkIGludCAqbnVtX2J1ZmZlcnMsCiAJCX0KIAogCQlwcm9jZXNzX251bV9idWZmZXJzKHEsIHNl
c3MsIG51bV9idWZmZXJzLCB0cnVlKTsKKwkJc2Vzcy0+Y2FwX3dpZHRoID0gc2Vzcy0+d2lkdGg7
CisJCXNlc3MtPmNhcF9oZWlnaHQgPSBzZXNzLT5oZWlnaHQ7CiAJCWJyZWFrOwogCWRlZmF1bHQ6
CiAJCXJldHVybiAtRUlOVkFMOwpAQCAtMjc4LDYgKzI4MCwxOSBAQCBzdGF0aWMgdm9pZCB2ZGVj
X3ZiMl9idWZfcXVldWUoc3RydWN0IHZiMl9idWZmZXIgKnZiKQogCXNjaGVkdWxlX3dvcmsoJnNl
c3MtPmVzcGFyc2VyX3F1ZXVlX3dvcmspOwogfQogCisvKgorICogVGhlIHN0cmVhbSBoZWFkZXIg
Y2FuIGJlIHBhcnNlZCB3aGlsZSB1c2Vyc3BhY2UgYWxsb2NhdGVzIGl0cyBidWZmZXJzLiBJZgor
ICogdGhleSBmaXQgYW55d2F5LCB1c2Vyc3BhY2UgaGFzIG5vIHJlYXNvbiB0byBjaGFuZ2UgdGhl
bS4KKyAqLworc3RhdGljIGJvb2wgdmRlY19jYXBfZml0cyhzdHJ1Y3QgYW12ZGVjX3Nlc3Npb24g
KnNlc3MpCit7CisJcmV0dXJuIHNlc3MtPmNoYW5nZWRfZm9ybWF0IHx8CisJICAgICAgIChzZXNz
LT5jYXBfd2lkdGggPT0gc2Vzcy0+d2lkdGggJiYKKwkJc2Vzcy0+Y2FwX2hlaWdodCA9PSBzZXNz
LT5oZWlnaHQgJiYKKwkJc2Vzcy0+bnVtX2RzdF9idWZzID49CisJCQl2NGwyX2N0cmxfZ19jdHJs
KHNlc3MtPmN0cmxfbWluX2J1Zl9jYXB0dXJlKSk7Cit9CisKIHN0YXRpYyBpbnQgdmRlY19zdGFy
dF9zdHJlYW1pbmcoc3RydWN0IHZiMl9xdWV1ZSAqcSwgdW5zaWduZWQgaW50IGNvdW50KQogewog
CXN0cnVjdCBhbXZkZWNfc2Vzc2lvbiAqc2VzcyA9IHZiMl9nZXRfZHJ2X3ByaXYocSk7CkBAIC0z
MDEsNyArMzE2LDcgQEAgc3RhdGljIGludCB2ZGVjX3N0YXJ0X3N0cmVhbWluZyhzdHJ1Y3QgdmIy
X3F1ZXVlICpxLCB1bnNpZ25lZCBpbnQgY291bnQpCiAKIAlpZiAoc2Vzcy0+c3RhdHVzID09IFNU
QVRVU19ORUVEU19SRVNVTUUgJiYKIAkgICAgcS0+dHlwZSA9PSBWNEwyX0JVRl9UWVBFX1ZJREVP
X0NBUFRVUkVfTVBMQU5FICYmCi0JICAgIHNlc3MtPmNoYW5nZWRfZm9ybWF0KSB7CisJICAgIHZk
ZWNfY2FwX2ZpdHMoc2VzcykpIHsKIAkJY29kZWNfb3BzLT5yZXN1bWUoc2Vzcyk7CiAJCXNlc3Mt
PnN0YXR1cyA9IFNUQVRVU19SVU5OSU5HOwogCQlyZXR1cm4gMDsKZGlmZiAtLWdpdCBhL2RyaXZl
cnMvc3RhZ2luZy9tZWRpYS9tZXNvbi92ZGVjL3ZkZWMuaCBiL2RyaXZlcnMvc3RhZ2luZy9tZWRp
YS9tZXNvbi92ZGVjL3ZkZWMuaAppbmRleCA3YTVkOGU4NzEuLjlhZjUxZGE3NiAxMDA2NDQKLS0t
IGEvZHJpdmVycy9zdGFnaW5nL21lZGlhL21lc29uL3ZkZWMvdmRlYy5oCisrKyBiL2RyaXZlcnMv
c3RhZ2luZy9tZWRpYS9tZXNvbi92ZGVjL3ZkZWMuaApAQCAtMjA5LDYgKzIwOSw4IEBAIGVudW0g
YW12ZGVjX3N0YXR1cyB7CiAgKiBAa2V5ZnJhbWVfZm91bmQ6IGZsYWcgc2V0IG9uY2UgYSBrZXlm
cmFtZSBoYXMgYmVlbiBwYXJzZWQKICAqIEBudW1fZHN0X2J1ZnM6IG51bWJlciBvZiBkZXN0aW5h
dGlvbiBidWZmZXJzCiAgKiBAY2hhbmdlZF9mb3JtYXQ6IHRoZSBmb3JtYXQgY2hhbmdlZAorICog
QGNhcF93aWR0aDogd2lkdGggd2hlbiB0aGUgZGVzdGluYXRpb24gYnVmZmVycyB3ZXJlIGFsbG9j
YXRlZAorICogQGNhcF9oZWlnaHQ6IGhlaWdodCB3aGVuIHRoZSBkZXN0aW5hdGlvbiBidWZmZXJz
IHdlcmUgYWxsb2NhdGVkCiAgKiBAY2FudmFzX2FsbG9jOiBhcnJheSBvZiBhbGwgdGhlIGNhbnZh
cyBJRHMgYWxsb2NhdGVkCiAgKiBAY2FudmFzX251bTogbnVtYmVyIG9mIGNhbnZhcyBJRHMgYWxs
b2NhdGVkCiAgKiBAdmlmaWZvX3ZhZGRyOiB2aXJ0dWFsIGFkZHJlc3MgZm9yIHRoZSBWSUZJRk8K
QEAgLTI1OCw2ICsyNjAsOCBAQCBzdHJ1Y3QgYW12ZGVjX3Nlc3Npb24gewogCXVuc2lnbmVkIGlu
dCBrZXlmcmFtZV9mb3VuZDsKIAl1bnNpZ25lZCBpbnQgbnVtX2RzdF9idWZzOwogCXVuc2lnbmVk
IGludCBjaGFuZ2VkX2Zvcm1hdDsKKwl1MzIgY2FwX3dpZHRoOworCXUzMiBjYXBfaGVpZ2h0Owog
CiAJdTggY2FudmFzX2FsbG9jW01BWF9DQU5WQVNdOwogCXUzMiBjYW52YXNfbnVtOwotLSAKMi40
My4wCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KbGlu
dXgtYW1sb2dpYyBtYWlsaW5nIGxpc3QKbGludXgtYW1sb2dpY0BsaXN0cy5pbmZyYWRlYWQub3Jn
Cmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtYW1sb2dp
Ywo=
