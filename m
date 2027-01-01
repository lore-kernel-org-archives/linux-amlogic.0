Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66665606A31F
	for <linux-amlogic@archiver.kernel.org>; Fri,  1 Jan 2027 17:49:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=As2izYEK;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qvBFGmzb
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Cc:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=rVyzf+F7KibUtkWoa05XMKkg5BXEXow5wJSbMsfmJyM=; b=As2izYEK2B3ZaNVaOtoa0X50so
	LyuYeqnqAEUIjEnSUT5W0r4qA6pBnVEIbMO3fkjE02IMA4GZw8V2seMwAYMtFIQbp9kNP5kN95uzI
	ix28lZDB3mfvP03fwZ69xOsafCo/br/AgXm25qjCQgob3xuVmoqtK52tELIad0CNJhIwmY7VWHHbL
	E0bZnhU0jXO64V3qcfyTsFKjym8ERHW15tX8Pj4E7KUVCSbf6bKMiWXFE+AoiKG3k1RatBVU3SrTI
	7a6lXPaHun7NhQgyPCSaEuSpZf6Pwvy2aGMwUEFpw8i16Ftfrjf2nU2i/ovQROI+GD5A88oBfyIq2
	jSRqLmTg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjgkO-00000001kBB-2F1K;
	Fri, 01 Jan 2027 17:49:00 +0000
Received: from mail-wr1-x42b.google.com ([2a00:1450:4864:20::42b])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjgjL-00000001jWo-3F6U
	for linux-amlogic@lists.infradead.org;
	Fri, 01 Jan 2027 17:48:32 +0000
Received: by mail-wr1-x42b.google.com with SMTP id ffacd0b85a97d-4efdb556955so4444171f8f.3
        for <linux-amlogic@lists.infradead.org>; Fri, 01 Jan 2027 09:47:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798825662; x=1799430462; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=1QAn7ES5FSlQp68SGfRkbuU5FqhKQ/cVgaP95H3E+XI=;
        b=qvBFGmzbfm4Eg4suv4JI+1O9OjnMNOBoCr2D2S+whb8ryvSuLlcvGsiSaLWc+QEzvh
         LdUV0M2Kk12yyRZJxERMPEsgDkTFPHvMqabfuT7gv6qtYuVNDblktbrXItf8ukeonce/
         trdR46O4ukXEfv7tp9zVJTUdWAt7ejqbxiNIPVU1ur/pxbjCnTjbURN2nEahqeanRuI1
         xAgqmWTF9xwYDtN9ubDb1gct9FLr7jnw46QnqS+70SEdIclLUBebSNJG4K+M0dbW/729
         E0vcZKcQ3DbYaGTaZ9LZP99Ah5R0BBPef90/ygcfKBPo3sFebEQU512vuGqBTxrvmEqY
         D+Lw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798825662; x=1799430462;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1QAn7ES5FSlQp68SGfRkbuU5FqhKQ/cVgaP95H3E+XI=;
        b=qA7TvLoLE0gW+1Lr5Iltzb57L/QDAGBTiEKOQ9Poig6uyWsj8QC/399Wa9KJDgW9Dp
         ataTiWfdbqxetToINiYgW0RFln/63K6s6PW+tBxvSWqmgZ442LuHYHSW04FH1lKiLwlY
         CUfCyuXXHd5LiTp0h5dt4Lwy/UIchBBR351PxjwHs0m7+Ust06UhOsYUy/CpVqNwXXO+
         XTQOkMPPgMO4DkNPX19rHB4Ui5OWp1th35DTIgJ7XjZujLhEkWqbpTGUo71lxAvLqE+a
         QPZkZrBpnyiBEv8AemioNwMcjjtLkzh71KwJ/2Hqayev9PPz0S6J7FU2qC2dMs+xsf8b
         GQJQ==
X-Forwarded-Encrypted: i=1; AL+hErFzlfJHOHZM3Jh0PK2N6FE+MNh9itZsQdIeBdSGe63xQP7WSeyGSaqjVgnXMWNK66tpzlQhWn5rnsSWCio5@lists.infradead.org
X-Gm-Message-State: AB4q+uHqi6QMcLefI2Pr4Q7ZsjGLGgcpixyz7QCz50avKSpU/zQykq5N
	TyfKprCIKd7zyD6UVTznIyX2/Qp4cn6RxehYHtVssVD0VqUkWnwKFyse
X-Gm-Gg: AZFdTZeFZ+0CpVSy05Wpni3Zn/6FI+AdFDXpM3FuJpNO8WdaMFdw/1tJmEhZyZcrYzD
	D/2AHyllK29Bc+IlYgW4QvAFOwvvTwUFpcMuVrdJgeZFRLRI7tRrU2+pPI6Ud70HJd2ygRuOTAl
	0vGkSCOPI7dX5x4nQ8M+sqQz2WMO+v9GW6rDGzR6gBxyMkt+pld+S3h8uDCLFMj7VI+pdyprlTi
	oGJdOz0fZemhKtogehx05Ekn0AypReBcxRhnsqHPWz+ygvCVHfcoQT957+6o3PBqEx1Ih1o+xbC
	Eve1h92Zih9LHoB6QXSFS1+GWQmCjk5QLO57rcd45/5ULhOJ1t7DWvx9v5q12c2FQ4IAU/VjrrZ
	gqvHpUF/A4QJeIxXkE2rym525DoR+uEutIYfYT6yJdyX0nF2GV7h5TDa5GT8WeeriR1Hs65GDF7
	wQgaAzkzjrhfibjrp70vlv6lQVnGB6Ph1CbZuOKhYmIzSlBVphZ1eLpACoRaBoWF1alx+UYzg32
	SgojzjYu0yrdgQVVQVIkjJ35KrZDDaAnpTc82C+x5Il72mjWMIJhOqNk7aQNCExE9ov5q+qOxMF
	8awcjneKvNkVIja34s96Q4PqLMzg7V3PDRt5pkLTWNy+oLfymKSF6MxiRGOR5tdWOofKmDIZP/9
	UaWQ1Xad5XSiSlgYVw50=
X-Received: by 2002:a05:600d:1c:b0:4bd:bed9:22ab with SMTP id 5b1f17b1804b1-4bdcf85bce6mr397382025e9.1.1798825662071;
        Fri, 01 Jan 2027 09:47:42 -0800 (PST)
Received: from DESKTOP-OSK5VOE ([2a01:e0a:d10:7e20:e1a8:a691:7fba:7056])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb0dd40a5sm945066925e9.1.2027.01.01.09.47.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 09:47:41 -0800 (PST)
From: =?UTF-8?q?St=C3=A9phane=20ANCELOT?= <sancelot88@gmail.com>
To: linux-media@vger.kernel.org
Subject: [PATCH 06/10] media: meson: vdec: vp9: do not loop over the buffers in use
Date: Fri,  1 Jan 2027 18:46:55 +0100
Message-ID: <20270101174659.883-7-sancelot88@gmail.com>
X-Mailer: git-send-email 2.53.0.windows.1
In-Reply-To: <20270101174659.883-1-sancelot88@gmail.com>
References: <20270101174659.883-1-sancelot88@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20270101_094805_815565_54743330 
X-CRM114-Status: GOOD (  12.38  )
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

VXNlcnNwYWNlIG1heSBxdWV1ZSBhIGJ1ZmZlciB0aGF0IGlzIHN0aWxsIGEgcmVmZXJlbmNlLiBX
aGVuIHR3byBvciBtb3JlCm9mIHRoZW0gYXJlIHF1ZXVlZCBhbmQgbm8gb3RoZXIsIGNvZGVjX3Zw
OV9nZXRfbmV3X2ZyYW1lKCkgc3dhcHMgdGhlbQpmb3JldmVyLCBpbiB0aGUgSVJRIHRocmVhZC4g
VGhpcyB3YXMgZm91bmQgYnkgcmVhZGluZyB0aGUgY29kZS4KCkxvb2sgZm9yIGFuIHVudXNlZCBi
dWZmZXIgb25jZSBpbnN0ZWFkLgoKVGhlIGFuYWx5c2lzLCB0aGUgcGF0Y2ggYW5kIHRoaXMgdGV4
dCB3ZXJlIHdyaXR0ZW4gd2l0aCBhbiBBSSBhc3Npc3RhbnQKKENsYXVkZSBDb2RlKS4KCkZpeGVz
OiAwMGM0MzA4OGFhNjggKCJtZWRpYTogbWVzb246IHZkZWM6IGFkZCBWUDkgZGVjb2RlciBzdXBw
b3J0IikKU2lnbmVkLW9mZi1ieTogU3TDqXBoYW5lIEFOQ0VMT1QgPHNhbmNlbG90ODhAZ21haWwu
Y29tPgotLS0KIGRyaXZlcnMvc3RhZ2luZy9tZWRpYS9tZXNvbi92ZGVjL2NvZGVjX3ZwOS5jIHwg
MjUgKysrKysrKysrLS0tLS0tLS0tLS0KIDEgZmlsZSBjaGFuZ2VkLCAxMSBpbnNlcnRpb25zKCsp
LCAxNCBkZWxldGlvbnMoLSkKCmRpZmYgLS1naXQgYS9kcml2ZXJzL3N0YWdpbmcvbWVkaWEvbWVz
b24vdmRlYy9jb2RlY192cDkuYyBiL2RyaXZlcnMvc3RhZ2luZy9tZWRpYS9tZXNvbi92ZGVjL2Nv
ZGVjX3ZwOS5jCmluZGV4IDVkZmQ0NGU5ZS4uMzNmMmE2NWFmIDEwMDY0NAotLS0gYS9kcml2ZXJz
L3N0YWdpbmcvbWVkaWEvbWVzb24vdmRlYy9jb2RlY192cDkuYworKysgYi9kcml2ZXJzL3N0YWdp
bmcvbWVkaWEvbWVzb24vdmRlYy9jb2RlY192cDkuYwpAQCAtMTIwMSwzMSArMTIwMSwyOCBAQCBz
dGF0aWMgc3RydWN0IHZwOV9mcmFtZSAqY29kZWNfdnA5X2dldF9uZXdfZnJhbWUoc3RydWN0IGFt
dmRlY19zZXNzaW9uICpzZXNzKQogewogCXN0cnVjdCBjb2RlY192cDkgKnZwOSA9IHNlc3MtPnBy
aXY7CiAJdW5pb24gcnBtX3BhcmFtICpwYXJhbSA9ICZ2cDktPnJwbV9wYXJhbTsKLQlzdHJ1Y3Qg
dmIyX3Y0bDJfYnVmZmVyICp2YnVmOworCXN0cnVjdCB2YjJfdjRsMl9idWZmZXIgKnZidWYgPSBO
VUxMOworCXN0cnVjdCB2NGwyX20ybV9idWZmZXIgKmJ1ZiwgKm47CiAJc3RydWN0IHZwOV9mcmFt
ZSAqbmV3X2ZyYW1lOwogCiAJbmV3X2ZyYW1lID0ga3phbGxvY19vYmooKm5ld19mcmFtZSk7CiAJ
aWYgKCFuZXdfZnJhbWUpCiAJCXJldHVybiBOVUxMOwogCi0JdmJ1ZiA9IHY0bDJfbTJtX2RzdF9i
dWZfcmVtb3ZlKHNlc3MtPm0ybV9jdHgpOworCS8qIFVzZXJzcGFjZSBhbHNvIHF1ZXVlcyBidWZm
ZXJzIHRoYXQgYXJlIHN0aWxsIHVzZWQgYXMgcmVmZXJlbmNlcyAqLworCXY0bDJfbTJtX2Zvcl9l
YWNoX2RzdF9idWZfc2FmZShzZXNzLT5tMm1fY3R4LCBidWYsIG4pIHsKKwkJaWYgKCFjb2RlY192
cDlfZ2V0X2ZyYW1lX2J5X2lkeCh2cDksIGJ1Zi0+dmIudmIyX2J1Zi5pbmRleCkpIHsKKwkJCXZi
dWYgPSAmYnVmLT52YjsKKwkJCWJyZWFrOworCQl9CisJfQorCiAJaWYgKCF2YnVmKSB7CiAJCWRl
dl9lcnIoc2Vzcy0+Y29yZS0+ZGV2LCAiTm8gZHN0IGJ1ZmZlciBhdmFpbGFibGVcbiIpOwogCQlr
ZnJlZShuZXdfZnJhbWUpOwogCQlyZXR1cm4gTlVMTDsKIAl9Ci0KLQl3aGlsZSAoY29kZWNfdnA5
X2dldF9mcmFtZV9ieV9pZHgodnA5LCB2YnVmLT52YjJfYnVmLmluZGV4KSkgewotCQlzdHJ1Y3Qg
dmIyX3Y0bDJfYnVmZmVyICpvbGRfdmJ1ZiA9IHZidWY7Ci0KLQkJdmJ1ZiA9IHY0bDJfbTJtX2Rz
dF9idWZfcmVtb3ZlKHNlc3MtPm0ybV9jdHgpOwotCQl2NGwyX20ybV9idWZfcXVldWUoc2Vzcy0+
bTJtX2N0eCwgb2xkX3ZidWYpOwotCQlpZiAoIXZidWYpIHsKLQkJCWRldl9lcnIoc2Vzcy0+Y29y
ZS0+ZGV2LCAiTm8gZHN0IGJ1ZmZlciBhdmFpbGFibGVcbiIpOwotCQkJa2ZyZWUobmV3X2ZyYW1l
KTsKLQkJCXJldHVybiBOVUxMOwotCQl9Ci0JfQorCXY0bDJfbTJtX2RzdF9idWZfcmVtb3ZlX2J5
X2J1ZihzZXNzLT5tMm1fY3R4LCB2YnVmKTsKIAogCW5ld19mcmFtZS0+dmJ1ZiA9IHZidWY7CiAJ
bmV3X2ZyYW1lLT5pbmRleCA9IHZidWYtPnZiMl9idWYuaW5kZXg7Ci0tIAoyLjQzLjAKCgpfX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpsaW51eC1hbWxvZ2lj
IG1haWxpbmcgbGlzdApsaW51eC1hbWxvZ2ljQGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0cDovL2xp
c3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1hbWxvZ2ljCg==
