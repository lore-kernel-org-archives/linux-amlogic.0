Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1370606A31A
	for <linux-amlogic@archiver.kernel.org>; Wed,  9 Dec 2026 18:19:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=cDO4uXlo;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dlAmtBQw;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kf6DffKh
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Liy9V0D4QmTqJOOMDBMAtXfHG2QYq+D86syNCoIrym4=; b=cDO4uXloeymccXmRdo866mJLUw
	gtSQAETEP8aBJxTizGZuWEm1ozn/PZGZKUHsZCTDaHcUCs6D7iL/ceqEYprMO13dxjgtN1HukaWqO
	LoXIuBGSdgUmP6+5WE9a4RByVsMefXSQCqXH+U2r1ooswSVuZ3o4foTq+yJ0NYdmwhUjCiK1iGrJb
	W8ZOa1Zhpy3It5yPYMiPqepoi/cHJh2iJeqBnrlBGtOCf/ZJvxlNq2xOycHE7wFd/P4tlhUyUhTi0
	D8HHo7bf+P1N32S7ro+P5yZVhgOWaCl5I6MhoIiGaUZxsTPJTla8B0oUpd85GYHjIFSDwtFsmXQuH
	uHENIiEg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbMG8-0000000CxAp-2WxG;
	Wed, 09 Dec 2026 18:19:20 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbMG4-0000000CxAU-3WmZ
	for linux-amlogic@lists.infradead.org;
	Wed, 09 Dec 2026 18:19:19 +0000
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9G1c9a3088611
	for <linux-amlogic@lists.infradead.org>; Wed, 9 Dec 2026 18:19:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=k0cUPsEk2ePAnhMaRUd2d680
	WD5UYaP7fpwNPy48p1w=; b=dlAmtBQwy46fjhulFqxFr6MZwNQVtreN8zD/ikJ0
	8eAcWoh25kAUPF5y9PAblCWUcmAWKOMnvLREezFDH9vz0H598m5FfaoVQxXBFtJf
	Ck7/JP8JCDdZb0azKaofIwi6igBTnq/KitmxN4zuIiJYTrB1mfgmm5MAu17Z2ur3
	1U5iceajtvWjtxw/5DBhtGz5MwNxujk6b+0gKUP/xz27AU9uYfJwoje6PIQ4t2NB
	aWlOPm4jH4eyJ71Vhz1nW2hbQgWShReVb+E0DaAtsKdJulFbzXkELtExvDKAJcD+
	1/hcszVPrpCt3my4KZSbk1ClUAIxq4QzROYt58XZ5fA6Yg==
Received: from mail-ua1-f72.google.com (mail-ua1-f72.google.com [209.85.222.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf173u87h-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-amlogic@lists.infradead.org>; Wed, 09 Dec 2026 18:19:15 +0000 (GMT)
Received: by mail-ua1-f72.google.com with SMTP id a1e0cc1a2514c-9905fc56b60so87971241.1
        for <linux-amlogic@lists.infradead.org>; Wed, 09 Dec 2026 10:19:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796840355; x=1797445155; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=k0cUPsEk2ePAnhMaRUd2d680WD5UYaP7fpwNPy48p1w=;
        b=kf6DffKhTiDMigBL/vdwmgNg1198bkJPlexWWAyWLFocLtbXe1a9y/Eu576Vh5LdT2
         B7jADR0P08nFHD1oDNxf/2ZTVu0zQ9pV8ZgSd/NImOOfxtP9O0EDUXPkXYT+KF1/nOhX
         pbzF4wq9sEe/HPAjKAfFwkBVx97O1n58c9HkIe8YUgFiH/IXl5U4eUweP3Ss3/Q1kQSa
         O1T+mY+XelW4nZXunJChYQIPVszPe3yyX4yUFAZOoBgEeHJejWlFYSIOCEx5uo+eRxsl
         fyonn+6EVD1gRIgGzrGtviHXtFvGqFO6nCc/PDD35t0pqcbs/PdQRZOHJPYRWnjYDFzn
         UoXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796840355; x=1797445155;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=k0cUPsEk2ePAnhMaRUd2d680WD5UYaP7fpwNPy48p1w=;
        b=u8cEPlD9wviunrF+m+LgN1RB5HXIYmDCL2+flwVmJjN2HsmvCdq6o8mVKQxQwjsige
         4CFDFW1x2GkPcrUGNuNDM983eD9PlG8MNeo50Ju4p0XlVPKiQvJFZldbIl7aohmGQ1mN
         8hjjEQaDwqTxlqgl9mjaJiNkBq8mCMjpc5TvG6aCx/S3Rb75YZ1Be2CgqZmYrNlL6OxX
         qNuLWkJZxWoWx7L3nCSMAH/qk1djSlo/XbROUq91Kc+Hs4OyHtqxWDhZggugsifTjiUy
         ezQ44JOsVqCu2M7wV1qhqRBAQGrn+6wzYj+SxzLu+1ofXNaZmPLzYk/x7rwSv99alPGX
         B0wA==
X-Forwarded-Encrypted: i=1; AL+hErEQwrPK1ruHSW3cBnSm0DdjqyHnnDRG/1p9N5cPhGtMEnVMB8Vu5i4MyMvD+vJiK3VjbIP9J+LmpL8fjkPa@lists.infradead.org
X-Gm-Message-State: AB4q+uGeOBfMAzY4EBKplWbm1eUKZRrwgWiaMZV3gY+axoG2oJvhEjYq
	FdfbTsIOW/fftM3dKGGz1bNxhIC5Vrs2EAZZK1m0Wp9CzUhFOtNe2Nc7gwbj8JOoEKvf8pE/h+L
	2ZHFE0DBDwR5T4hRO9UYalJ9wO8val2chzeFmcXFqH3XYWyA0Cxs/K6spojwhJEQgmz1WxSVhlS
	jm1O95gA==
X-Gm-Gg: AZFdTZfnxYEfkZZfEhXvfjoBpznQnBFHfBzr7tFxo//RueZnhv70Hm9G5rErQdgwYol
	YfZaCad9w2IsD3WpV5Rzx66p5Pvze3YCm2xUM4x0CdvYNzM3OK0cWpCuriZ70/vvylxpeRJq0uL
	Lp4PVdPnztWFgRKnYo2ZBgtAKQB6vMMjk0jxw+UqaJ4MwoexGmjR/uhzROTACnBho1ItovlAD69
	1LBlAA5Ktj2gLnrrA8YfuF60vdqeijphLi+WgMNMmzx8KugfbcogKzldhvvuCNGKKGBcSbhVE39
	NrW0GsAFkXVZy1Br8fU2yBhMmKt4nVTFiqKB8OmZk+wdN0TL2G3j6XxG1zLDr67IlfsdPYztwfb
	YOvDCC8bwCRlmYnnxvYwRYiVF7X2wLedCsfiCOPI0p77rYyinneuer9zfqcArtqAe5yUy
X-Received: by 2002:a05:6102:2c0d:b0:7c8:78bd:fd7a with SMTP id ada2fe7eead31-7db5ba1d218mr113611137.25.1796840354929;
        Wed, 09 Dec 2026 10:19:14 -0800 (PST)
X-Received: by 2002:a05:6102:2c0d:b0:7c8:78bd:fd7a with SMTP id ada2fe7eead31-7db5ba1d218mr113601137.25.1796840354359;
        Wed, 09 Dec 2026 10:19:14 -0800 (PST)
Received: from mai.linaro.org ([2a05:6e02:1041:c10:7d20:e20f:a77f:4ef7])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e19604d2e6sm1209045f8f.23.2026.12.09.10.19.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 10:19:13 -0800 (PST)
Date: Wed, 9 Dec 2026 19:19:11 +0100
From: Daniel Lezcano <daniel.lezcano@oss.qualcomm.com>
To: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
Cc: Guillaume La Roque <glaroque@baylibre.com>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Daniel Lezcano <daniel.lezcano@kernel.org>,
        Zhang Rui <rui.zhang@intel.com>, Lukasz Luba <lukasz.luba@arm.com>,
        Amit Kucheria <amit.kucheria@linaro.org>, linux-pm@vger.kernel.org,
        linux-amlogic@lists.infradead.org
Subject: Re: [PATCH] thermal/drivers/amlogic: Disable the sensor after the
 zone is gone
Message-ID: <axmbn7_dPOfSiR7Y@mai.linaro.org>
References: <20261129-s2p-d95-v1-1-3618c6d48854@mbzuai.ac.ae>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261129-s2p-d95-v1-1-3618c6d48854@mbzuai.ac.ae>
X-Proofpoint-GUID: xWp3YKYCEOoXc8f25noWWnLVvW3u82U4
X-Authority-Analysis: v=2.4 cv=Ut72pOwB c=1 sm=1 tr=0 ts=6b199ba3 cx=c_pps
 a=ULNsgckmlI/WJG3HAyAuOQ==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=EGp-5bohxnGQSSY2OukA:9
 a=CjuIK1q_8ugA:10 a=1WsBpfsz9X-RYQiigVTh:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA2OCBTYWx0ZWRfX/Cv8oqfixpeo
 zFFWUTIIgyP5ItLev6I2h0lwxgjNV0wWYB8R75uxFjpIE+Bqo4X0Nm0Eg+tFcwBCK0V1ZEtfJ1n
 kQB6V8K2WvFt8F/Rojj3/wmPhRQWTkg=
X-Proofpoint-ORIG-GUID: xWp3YKYCEOoXc8f25noWWnLVvW3u82U4
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA2OCBTYWx0ZWRfX4OJpNn+oH2hP
 U4x8s3XnEPlt/KuOqSDv/W/zFCXxNW9pWhhisKrEbrssHjJiGbyO1kkLOeDk8F1ucIGAnkRJcrR
 7cnZ7NgPkVdoWYM5OvIPlxIqunj7dLqyddPu6AJWEZOVMGur1ik8RSByXfbqm/dQykNVDTFE3kI
 Pj/WSItSG1JzSw9JmJZopqPoZFZYkJg5hhUyOcCd0/RmyCI9k+t47yamdlPNvFcjyi/ffliKI6H
 DzMaoHmRrVPKxbxcRG5K7VdYJyh74BTIYxIeX90z5RrdLHGTpj6QuaWs6E1NLIQOsgy6mJ/3BeF
 HeD08zpOV6a/nychCSNsEnHi8mZLZ7+kyqLGTLH3as37lsoFwOZ1bObTePKmkfP+8twRpJ4Em4+
 lw1ALokHDPsquOtLeofCBs/h3UMhIJfrGchiDF3vBd7Od2wxSX/fVFWiHgyAuZ854lU3sC/4/Y8
 9YxS6OoQ+4pvBkQ+U2Q==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 phishscore=0 bulkscore=0 spamscore=0
 malwarescore=0 adultscore=0 suspectscore=0 priorityscore=1501
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090068
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_101917_755911_469F1955 
X-CRM114-Status: GOOD (  15.11  )
X-Spam-Score: -2.8 (--)
X-BeenThere: linux-amlogic@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-amlogic.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-amlogic/>
List-Post: <mailto:linux-amlogic@lists.infradead.org>
List-Help: <mailto:linux-amlogic-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-amlogic>,
 <mailto:linux-amlogic-request@lists.infradead.org?subject=subscribe>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "linux-amlogic" <linux-amlogic-bounces@lists.infradead.org>
X-Spam-Status: No, score=-9.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Nov 29, 2026 at 11:31:09AM +0400, Arina Kharlamova wrote:
> The thermal zone is registered with devm_thermal_of_zone_register(),
> so it is unregistered only after amlogic_thermal_remove() has run. The
> remove callback disables the sensor and its clocks, and until the
> devres release a polling or sysfs temperature read accesses the sensor
> registers with the clocks off.
> 
> Enable the sensor before the zone is registered and disable it from a
> devm action, so that the zone is unregistered first. This also means
> the first temperature read at registration sees an enabled sensor.
> 
> Fixes: 421eda108e6c ("thermal: amlogic: Add thermal driver to support G12 SoCs")
> Signed-off-by: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
> ---
> Found by checks derived from the spec2patch kernel API specifications,
> with the help of an AI coding assistant (Claude); I reviewed the
> analysis and the fix.
> ---

Applied, thanks

_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic
