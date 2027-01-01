Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C598606A31F
	for <linux-amlogic@archiver.kernel.org>; Fri,  1 Jan 2027 17:48:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=EKBqjy9N;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=DAw8RtrB;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NMYelUd4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Cc:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=kOsiV4yf3llSEhz3atVrelkrTdAd9Y7wIYKCqNQlVOc=; b=EKBqjy9NwM4nB5XZ3ceTkj2UmT
	Ui4s4MPxgkDsFv4JsdBJwgnkFLSJenwXnwbNo34uTEnSuVl9s2Dkn/7jUoimgFwN4C+DCeNCIB2s5
	CnOYwWgTT9slh9RB0b4s/wpdYu2uEEWMbx8Il+toJ837sWIPsR+5RWhxzLnW0cV5AocuGg8zTkAGX
	MT7XMBbYjzttmk2LarrwCGABLTntI0qNtACGoPRG4PP1WXl6Ive6EcVpgGme9hMdN3VU0ZA9VUuKc
	944yyELzqEtlX09Thqe11q0J5KYLfU5xpTcgwaeaOx90dZl9EyM+j6VzGs2V+7j6dXVbQSh1Bm1Nw
	9rFknPAQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjgjZ-00000001jca-0uDM;
	Fri, 01 Jan 2027 17:48:09 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjgjG-00000001jXK-0MXG
	for linux-amlogic@bombadil.infradead.org;
	Fri, 01 Jan 2027 17:48:05 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:Content-Type
	:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Sender:Reply-To:Content-ID:Content-Description;
	bh=oFpZLZwUMvAWBykU3dIlDrnrjdxSZZli8TdAIKFexf4=; b=DAw8RtrBVBvx85oVBfGBYY3/Cc
	rvsTSEHXQw2nOkiCHeGzFJAYd6ujSydejnjU7LVRDzyXLdwwt+Ki77uWYc7eKuVJA9qSq8xwxuKst
	9o62B/6Swt5LdGsss9KHNLp8mJhwzuIZWEaQ89o2PUqQcNs9N/7ZYj7m1xzxgoIir9Kdr8pJx1PTC
	FHPyrZEOTOAeU827dG3nYiCytpyAvNOC8/5u2GrnvQBA0FnM5kTCE38L37gwzdU3uXcjtRJAJ/na4
	Um/6+x48JXFekpNTsrAeRUXDstBExoQIyfdqcMH3Cn7pWkdUEVO+9pEu1QZpUZv6QMPXqnHFeebu0
	R12q6Byw==;
Received: from mail-wm1-x32d.google.com ([2a00:1450:4864:20::32d])
	by desiato.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjgjD-0000000HUWx-22Ec
	for linux-amlogic@lists.infradead.org;
	Fri, 01 Jan 2027 17:47:49 +0000
Received: by mail-wm1-x32d.google.com with SMTP id 5b1f17b1804b1-4bf4d6d11e4so3146625e9.2
        for <linux-amlogic@lists.infradead.org>; Fri, 01 Jan 2027 09:47:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798825666; x=1799430466; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=oFpZLZwUMvAWBykU3dIlDrnrjdxSZZli8TdAIKFexf4=;
        b=NMYelUd4DYeJIdVYhheU3JNkGgQVlTa1z9gjWTXr76Ox81DqBOdJrjOSBbQHAx3YeP
         oUzSfXC0ZQVMPXq3AxbJ46kdqQh/+gT072LVJ5Ay6o1PoxTxhYt2v7zl5r6YVzpHnRDq
         E69bmWe1TkVRqbzYJibJTI1TYUaUXWddhuL/Cj/1GoQRoZTP6eQSbu9cG/53zAVlORip
         HmrHr22gU6kihdPT9myJ8Z9WTCyL3Dp0rP/8eW9gubLvoK8pDGQRIL0q3cw5jMq2QZWI
         2FoEOIad8h3UnoUj4BPnieVhwG/9OVe6azEoMcdYcybz3qdsbSL4S0TEk3f8y9oP0kGT
         AFOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798825666; x=1799430466;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oFpZLZwUMvAWBykU3dIlDrnrjdxSZZli8TdAIKFexf4=;
        b=ezJtcuMZOKTpMwhfytARTiKAa646YlBktLipqXK1S0PdpojiRxeRuwoxluzkFff5U4
         GAJFOQJoVkpoVO7Oel2+3tnyshcuELv+m/nZRSPxS0wcf5jik2y2pA9/MjF+qVQiQ6Sw
         kixjFZn/K2vlHhPWl689nVt3r/+uro2LIjrU0B+92+bcie460yu1wOQcxFlGKOuzRymR
         NPSLVcSI2lvdOS0I8vqZ5/qeuqMjDsyYfObU+CTzmqqAXeagc6IL6cTjt+d/Q2+mjKUI
         wZ69VCHFKVXDdYr+Bou9zDWnANqGZ1G6JWptyMgyev3pOMXlhCPi04AOBTpqxsu0Nf1k
         ZSJg==
X-Forwarded-Encrypted: i=1; AL+hErGQ5kSV0V+467aRSdU4zkKm5B9FFyuFdmKop2iHVyyPmQ+m8J5gKHDTfMHfC+i481ls7K0sGCrkw688eBy5@lists.infradead.org
X-Gm-Message-State: AB4q+uHsCxR/NrVsmD/OWpm0aL5rtZCpuDyLD8r2XH3H1U6BTPY/R4Ij
	2XiBkDXGzh8buO+r0yESoVsb1jkdHAOFtzREzNNMZKe2xlOR8La2hGlT
X-Gm-Gg: AZFdTZdpfm9gR97SltdtzjfGGdLcByRMSsBi7WyXKBMB6Bgdpogvq0QCG9ftQJQmtbZ
	6gyaPSIZPUE047WKiL8L6j0N9HTcOCIPrd4Aoim5WhnHcCBxwcOFTDFjVEW3NHtshVYRgX77jIu
	W8rCUozopCvbpPfPkJRYKtgbDcKivlbBG0USmRIkUbXE9zuOtL8fQGq1Ukapxqq92hSLnH03Cn5
	Q00rkM2KzLGzxEe1G8HQeTThioPQSb+SWap3RgzQgmxT9dbe1xw46Y7ZLzflInf480PUJNxeayS
	KZNbkgRnyiKilIYroifWkTM28eX3uXPcqFTV3hudDW8nAzIm3ceyj0ILG7EvTSz3uj4YWZe+tLv
	yuieMnexXS7RAIk2UwIwlfPwHVNfB7YqVGJxK1h6TjH0PVCJKs9KAQ8FbFD8zq7OcNkXz+qsi+W
	gY6OjThZhROUfNMkeYmJgEQj0wp/n5wHPPDrKMzuUmf+63IMTMzAqwd8m04ABdMUgKCPfPfWhFl
	0sQpoB9W6maKCvvfTxX+9XUB64YLjUFUD8sAqfnYqBMaF50BQmGz/IaLGMs1FV92/7N4F6IF+b9
	RjcFBkWfkSJ0hVfOfTS9Wk+tCR28Uan9V4slAkLDgjCHLuSpuKlRyC+DunMsg9YSZh/pvbFmb+3
	z/xugwdJWmL53yGDPkls=
X-Received: by 2002:a05:600c:83c4:b0:4bb:b6a5:3747 with SMTP id 5b1f17b1804b1-4bdcf8a0addmr477189585e9.18.1798825665851;
        Fri, 01 Jan 2027 09:47:45 -0800 (PST)
Received: from DESKTOP-OSK5VOE ([2a01:e0a:d10:7e20:e1a8:a691:7fba:7056])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb0dd40a5sm945066925e9.1.2027.01.01.09.47.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 09:47:45 -0800 (PST)
From: =?UTF-8?q?St=C3=A9phane=20ANCELOT?= <sancelot88@gmail.com>
To: linux-media@vger.kernel.org
Subject: [PATCH 08/10] media: meson: vdec: vp9: wait for a key frame
Date: Fri,  1 Jan 2027 18:46:57 +0100
Message-ID: <20270101174659.883-9-sancelot88@gmail.com>
X-Mailer: git-send-email 2.53.0.windows.1
In-Reply-To: <20270101174659.883-1-sancelot88@gmail.com>
References: <20270101174659.883-1-sancelot88@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20270101_174747_658647_389E4B0E 
X-CRM114-Status: GOOD (  14.39  )
X-Spam-Score: 0.1 (/)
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

V2hlbiB0aGUgc3RyZWFtIHN0YXJ0cyBvbiBhbm90aGVyIGZyYW1lLCBhcyBhZnRlciB0d28gcXVp
Y2sgc2Vla3MsIGl0cwpyZWZlcmVuY2VzIGRvIG5vdCBleGlzdC4gSXQgaXMgZGVjb2RlZCBhbnl3
YXkgKCJjb3VsZG4ndCBmaW5kIFZQOSByZWYgLTEiKQphbmQgcGxheWJhY2sgb2Z0ZW4gZnJlZXpl
cy4KCkRpc2NhcmQgZXZlcnl0aGluZyB1cCB0byB0aGUgZmlyc3Qga2V5IGZyYW1lLiBUaGUgdmFs
dWUgdGhhdCB0ZWxscyB0aGUKZmlybXdhcmUgdG8gc2tpcCBhIGZyYW1lIGNvbWVzIGZyb20gdGhl
IEFtbG9naWMgdmVuZG9yIGRyaXZlciwgd2hlcmUgaXQgaXMKVlA5XzEwQl9ESVNDQVJEX05BTCB0
b28uCgpUaGUgYW5hbHlzaXMsIHRoZSBwYXRjaCBhbmQgdGhpcyB0ZXh0IHdlcmUgd3JpdHRlbiB3
aXRoIGFuIEFJIGFzc2lzdGFudAooQ2xhdWRlIENvZGUpLgoKRml4ZXM6IDAwYzQzMDg4YWE2OCAo
Im1lZGlhOiBtZXNvbjogdmRlYzogYWRkIFZQOSBkZWNvZGVyIHN1cHBvcnQiKQpTaWduZWQtb2Zm
LWJ5OiBTdMOpcGhhbmUgQU5DRUxPVCA8c2FuY2Vsb3Q4OEBnbWFpbC5jb20+Ci0tLQogZHJpdmVy
cy9zdGFnaW5nL21lZGlhL21lc29uL3ZkZWMvY29kZWNfdnA5LmMgfCAzMSArKysrKysrKysrKysr
KysrKysrKwogMSBmaWxlIGNoYW5nZWQsIDMxIGluc2VydGlvbnMoKykKCmRpZmYgLS1naXQgYS9k
cml2ZXJzL3N0YWdpbmcvbWVkaWEvbWVzb24vdmRlYy9jb2RlY192cDkuYyBiL2RyaXZlcnMvc3Rh
Z2luZy9tZWRpYS9tZXNvbi92ZGVjL2NvZGVjX3ZwOS5jCmluZGV4IGQxMDI4Y2U2Yi4uZTQ5YjI1
OWQxIDEwMDY0NAotLS0gYS9kcml2ZXJzL3N0YWdpbmcvbWVkaWEvbWVzb24vdmRlYy9jb2RlY192
cDkuYworKysgYi9kcml2ZXJzL3N0YWdpbmcvbWVkaWEvbWVzb24vdmRlYy9jb2RlY192cDkuYwpA
QCAtMTYsNiArMTYsNyBAQAogLyogSEVWQyByZWcgbWFwcGluZyAqLwogI2RlZmluZSBWUDlfREVD
X1NUQVRVU19SRUcJSEVWQ19BU1NJU1RfU0NSQVRDSF8wCiAJI2RlZmluZSBWUDlfMTBCX0RFQ09E
RV9TTElDRQk1CisJI2RlZmluZSBWUDlfMTBCX0RJU0NBUkRfTkFMCTYKIAkjZGVmaW5lIFZQOV9I
RUFEX1BBUlNFUl9ET05FCTB4ZjAKICNkZWZpbmUgVlA5X1JQTV9CVUZGRVIJCUhFVkNfQVNTSVNU
X1NDUkFUQ0hfMQogI2RlZmluZSBWUDlfU0hPUlRfVEVSTV9SUFMJSEVWQ19BU1NJU1RfU0NSQVRD
SF8yCkBAIC00NDUsNiArNDQ2LDkgQEAgc3RydWN0IGNvZGVjX3ZwOSB7CiAJLyogVGhlIGRlY29k
ZXIgaXMgcGF1c2VkIHVudGlsIGEgQ0FQVFVSRSBidWZmZXIgaXMgZnJlZSAqLwogCWJvb2wgd2Fp
dF9idWY7CiAKKwkvKiBBIGtleSBmcmFtZSB3YXMgZm91bmQ6IHRoZSByZWZlcmVuY2VzIGFyZSB2
YWxpZCAqLworCWJvb2wgaGFzX2tleWZyYW1lOworCiAJLyogQ29tbW9uIHBhcnQgd2l0aCB0aGUg
SEVWQyBkZWNvZGVyICovCiAJc3RydWN0IGNvZGVjX2hldmNfY29tbW9uIGNvbW1vbjsKIApAQCAt
MjE0OCw2ICsyMTUyLDI3IEBAIHN0YXRpYyB2b2lkIGFkYXB0X2NvZWZfcHJvYnMoaW50IHByZXZf
a2YsIGludCBjdXJfa2YsIGludCBwcmVfZmMsCiAJfQogfQogCitzdGF0aWMgYm9vbCBjb2RlY192
cDlfaXNfa2V5ZnJhbWUoc3RydWN0IGNvZGVjX3ZwOSAqdnA5KQoreworCXVuaW9uIHJwbV9wYXJh
bSAqcGFyYW0gPSAmdnA5LT5ycG1fcGFyYW07CisKKwlyZXR1cm4gIXBhcmFtLT5wLnNob3dfZXhp
c3RpbmdfZnJhbWUgJiYKKwkgICAgICAgcGFyYW0tPnAuZnJhbWVfdHlwZSA9PSBLRVlfRlJBTUU7
Cit9CisKKy8qIFRoZSBzdHJlYW0gc3RhcnRzIG9uIGEgZnJhbWUgdGhhdCBsYWNrcyBpdHMgcmVm
ZXJlbmNlcywgYXMgYWZ0ZXIgYSBzZWVrICovCitzdGF0aWMgdm9pZCBjb2RlY192cDlfZGlzY2Fy
ZF9mcmFtZShzdHJ1Y3QgYW12ZGVjX3Nlc3Npb24gKnNlc3MpCit7CisJc3RydWN0IGNvZGVjX3Zw
OSAqdnA5ID0gc2Vzcy0+cHJpdjsKKwl1bmlvbiBycG1fcGFyYW0gKnBhcmFtID0gJnZwOS0+cnBt
X3BhcmFtOworCisJLyogSGlkZGVuIGZyYW1lcyBoYXZlIG5vIHRpbWVzdGFtcCBvZiB0aGVpciBv
d24gKi8KKwlpZiAocGFyYW0tPnAuc2hvd19leGlzdGluZ19mcmFtZSB8fCBwYXJhbS0+cC5zaG93
X2ZyYW1lKQorCQlhbXZkZWNfZHJvcF90cyhzZXNzKTsKKworCWFtdmRlY193cml0ZV9kb3Moc2Vz
cy0+Y29yZSwgVlA5X0RFQ19TVEFUVVNfUkVHLCBWUDlfMTBCX0RJU0NBUkRfTkFMKTsKK30KKwog
c3RhdGljIGlycXJldHVybl90IGNvZGVjX3ZwOV90aHJlYWRlZF9pc3Ioc3RydWN0IGFtdmRlY19z
ZXNzaW9uICpzZXNzKQogewogCXN0cnVjdCBhbXZkZWNfY29yZSAqY29yZSA9IHNlc3MtPmNvcmU7
CkBAIC0yMjAyLDYgKzIyMjcsMTIgQEAgc3RhdGljIGlycXJldHVybl90IGNvZGVjX3ZwOV90aHJl
YWRlZF9pc3Ioc3RydWN0IGFtdmRlY19zZXNzaW9uICpzZXNzKQogCWNvZGVjX3ZwOV91cGRhdGVf
cmVmKHZwOSk7CiAKIAljb2RlY192cDlfZmV0Y2hfcnBtKHNlc3MpOworCWlmICghdnA5LT5oYXNf
a2V5ZnJhbWUgJiYgIWNvZGVjX3ZwOV9pc19rZXlmcmFtZSh2cDkpKSB7CisJCWNvZGVjX3ZwOV9k
aXNjYXJkX2ZyYW1lKHNlc3MpOworCQlnb3RvIHVubG9jazsKKwl9CisJdnA5LT5oYXNfa2V5ZnJh
bWUgPSB0cnVlOworCiAJaWYgKHZwOS0+cnBtX3BhcmFtLnAuc2hvd19leGlzdGluZ19mcmFtZSkg
ewogCQljb2RlY192cDlfc2hvd19leGlzdGluZ19mcmFtZShzZXNzKTsKIAkJZ290byB1bmxvY2s7
Ci0tIAoyLjQzLjAKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fXwpsaW51eC1hbWxvZ2ljIG1haWxpbmcgbGlzdApsaW51eC1hbWxvZ2ljQGxpc3RzLmluZnJh
ZGVhZC5vcmcKaHR0cDovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51
eC1hbWxvZ2ljCg==
