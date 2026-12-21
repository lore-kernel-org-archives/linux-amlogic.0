Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24A82606A334
	for <linux-amlogic@archiver.kernel.org>; Mon, 21 Dec 2026 06:15:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=CW1lA5LX;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Fk6NW1iO;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=c8j2dClu
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:From:References:Cc:To:
	Subject:MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=uxeYcTt/OMWpQ4I2LZ8kp8T3uTFnWPxF8edIGiQ1o/4=; b=CW1lA5LXXwxmQvx3cziq4xH/Zi
	q8LPOE/V2bfaOT6THxTPk9wfeD5Zfxs7M6kNWquVaQCnJQx1Q6j4BFrIeWrmgWs7HnyCBZMFrmwId
	JblELr+18k6BrxcJMosiTnPZo8kqtuBGrKSCBU15AiybW1JWbQzNBqyYq7jhC2fdN1BZYI0ZiNwr4
	pCOQk2UdXPQLB324m+Q8yMQbpmKanK2iU5G812Wial9y/UiBgTKN58G18xLq60BBLCdvnGjbG5ogf
	kbRTrMugN/nGaY2OfL1U2LzF/6bGRXeDKFhFW8aQ2cma6fAJU0/9BimWArubuF3C0CIUKaUDUOgSm
	3aXD7FZA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfWgR-00000007FhT-1Nn7;
	Mon, 21 Dec 2026 06:15:43 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfWgP-00000007Fgl-1YAB
	for linux-amlogic@lists.infradead.org;
	Mon, 21 Dec 2026 06:15:42 +0000
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL4aXXp1414329
	for <linux-amlogic@lists.infradead.org>; Mon, 21 Dec 2026 06:15:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	UA7GDHnRif/cIppz+PMaJBh885gIGI9kasas81hzQ70=; b=Fk6NW1iOjo3Xti5p
	5NRhFyMnfhzhDvQEYkedjCSVQzK4Xbp5Kkp9/iEcTx5cTHG+EEIfJ4lXpF7VVott
	ByxS2w8gWsK5xo7XNPuOjsbpFtPeb8t/dpmkuVSaBJu2RZW4pn+WvjLq8GlWHiAG
	4rIKrMj6FGlEdrRsCT2zzFriZDVpsgVA1rXC4q+ujO9sdUSJSlvMAxFUVqaTrJ0y
	VIfUw1PZBa1uLEojlR1um/MlMlI8JQ4JQe/g678+Tkthy4IJroJjqe+St+hRI0UB
	xm2Z8BQK/iRIWxai75LQiMCm5Bc2GbkZRjxqdIR5uPLmT3y0aefNjcFAjPVorMrc
	WVMFzA==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnj544x8m-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-amlogic@lists.infradead.org>; Mon, 21 Dec 2026 06:15:40 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8f24b1c3349so552759b3a.2
        for <linux-amlogic@lists.infradead.org>; Sun, 20 Dec 2026 22:15:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797833740; x=1798438540; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UA7GDHnRif/cIppz+PMaJBh885gIGI9kasas81hzQ70=;
        b=c8j2dCluYghXWD7EpDsXxy9vrXLytEB5/dDPq1r4zHcY7sIYAcG7w0Lnmi5XW/DQwV
         PEZzqr6z8MmydkQ1Bvz8J2UHrLNOZ0BWkwOvMoxUbNmEOpC6L/mnZbc0kzy1RLWAdymj
         CnRYm0E+T4bZ1Mvyrm1TlCqqnEH6/pf/EeJe/Ay56vdEqyaaPpyzMYzHnRKMNZBawyiY
         S82cul89Iq9y4FsW2I06jYb9S++64QKJb7hNSmXdSz6Qo/YIqxaOSAHH2UEXs9BhCiUs
         qhtTHSU2UqLZa0jrCuswwAnXe4ZBF5Ps8W7n10+lCyvVBF9btANsbxXle0Uxe9kLRPqA
         CWLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797833740; x=1798438540;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UA7GDHnRif/cIppz+PMaJBh885gIGI9kasas81hzQ70=;
        b=S05MyaP+mxbuSvK+9090XEcjyjUocs3/96GyQSa9hZ6pYqFY+sgLab0lLKkWZODnOv
         iapRYMrazPMnedGwM/T3JLh4yWYto2q6a22nMCv6WjtOScXmkB2Hob4gQD5cWidOLfQN
         sibhXGEQyQATWgzDHO6uPQ9yhQ9f/MIkuypKlE7BvqOdm9l9nBGdmhnE4qT4gYSPZkNI
         R17Lb/MIdvFrRyb/BFILpLXDpmKHsxmVU5xvZ9YTSVWxugU32Qi0rhQHnLz1UMUjYANN
         mJbvjilMJtdeTYDULN+p77+SLMECWRLx67J0CjKz0iuGZsN1H8cmB1oJ9vj0za+RY17T
         tEJg==
X-Forwarded-Encrypted: i=1; AL+hErFFzY3Uf1MMnintHp07KrkYqd1iD9PnYJl5mAeSAA6vIKwftuNSdsjGGp4o+xlPjLy1FgxRE+BOmol20+9F@lists.infradead.org
X-Gm-Message-State: AB4q+uFuXSUv/jqvv6PqC2ob8JweJulyZ19LypDf6dxTe/wlMxAGG9gZ
	f6gYEYcf6Wu6qDQHPMTUHgSDkVxI1HFkqJV+AznHVbyu2E3jjU/ty8kKvHwKPSSY9vF2ci1BNr9
	SqqzQt8/Sn1wSWXyp/+q+RutpsK2qFQlthfcevSOYa5TbQiF8gx07oEYBx/VBGfIh1YSvzrsE1g
	==
X-Gm-Gg: AZFdTZciXutFDzGfX/1wkyOYK+kvQG8vGr7KeuiaG2oCHbjyIKTDGeydYcE2UH9tdWs
	7CM7oLKXT+saEWcnTjO2EWOeI02ITeFYGSkMuR5AirHbw1k/EWufi76+MlGhaXHvCl7VoCa7oT9
	F1DQXhicObOkxzqoh8z7hHF4LWRhLboCGQzvrdZquoq79Xl49MxBx2GeN+M/RZrmRCPKxTNwG1s
	YYwZHuSLhbO9QkIe+V2k4QsRK1r8dyOqCvm0NZtmP9n5ydjoEH0s+BQjrtkEmreo+hMh2/5Zf7i
	fkFQEcg2d67tgqI47DPHdNPcxdolwDypMubqVrekQ8POGqkxIFamHwBrHcHqcGax4yUbAo649FI
	0p/LLkcw9Gt12PnCjAdMOcThM5XkfiD3CUmsdMf4ITWEpepXgnZWqP+NY7IThiT3LnOtPvDgvNq
	8zHEtIHkmRhluUI/5PPg==
X-Received: by 2002:a05:6a00:ae0b:b0:8f2:49f8:84df with SMTP id d2e1a72fcca58-8f249f8857emr3871860b3a.53.1797833739973;
        Sun, 20 Dec 2026 22:15:39 -0800 (PST)
X-Received: by 2002:a05:6a00:ae0b:b0:8f2:49f8:84df with SMTP id d2e1a72fcca58-8f249f8857emr3871826b3a.53.1797833739335;
        Sun, 20 Dec 2026 22:15:39 -0800 (PST)
Received: from [10.218.42.145] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f245d9c3a2sm4468304b3a.0.2026.12.20.22.15.34
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 20 Dec 2026 22:15:39 -0800 (PST)
Message-ID: <ec6f398d-db18-4271-9a73-078bead3e9a7@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 11:45:32 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] PCI: meson: Raise N_FTS and advertise the matching L0s
 exit latency
To: Igor Velkov <iav@iav.lv>
Cc: Yue Wang <yue.wang@Amlogic.com>,
        Lorenzo Pieralisi
 <lpieralisi@kernel.org>,
        =?UTF-8?Q?Krzysztof_Wilczy=C5=84ski?=
 <kwilczynski@kernel.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Bjorn Helgaas <bhelgaas@google.com>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Kevin Hilman <khilman@baylibre.com>,
        Jerome Brunet <jbrunet@baylibre.com>,
        Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
        linux-pci@vger.kernel.org, linux-amlogic@lists.infradead.org,
        linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
        Lucas Tanure <tanure@linux.com>, stable@vger.kernel.org
References: <20261219-b4-pci-meson-n-fts-v1-1-65985ef811c3@iav.lv>
 <c040920d-d656-419e-a137-0eea306057bd@oss.qualcomm.com>
 <20261221-072422-re-30f4aad6@iav.lv>
Content-Language: en-US
From: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
In-Reply-To: <20261221-072422-re-30f4aad6@iav.lv>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAxNyBTYWx0ZWRfX07LQ7JWnYnHA
 ppS25ij+OqPHdfDpxeINPHA8Wt0svDrNpwF3NM+eOZgEamoVKa2MkIDE3NpNHS/34mL7MCqOTZX
 b0BY/0K4uiztBKlDje6Ei4YsGlCWt3WDHO8ziS9p7peH8dGY1B7so30BzfBB/h9QSPgRzVGbwdz
 Jx9Snu3UKzAgAAyx5JHE8G7kLI6wV9Ux0y8ZkdW4iDWmb1XIXPxlxyCYtdCvFudhXfk/dPedrcq
 DCXDHTgG9dkHn/TE5O/Lyff/7p3jlniG8Ps5/DxcmDwvMpR0s9QOXJv6FPZsl+i5dEOy69gNOTO
 pXjICqIJVts/QQkE0JODVKDPA+4rlIpxwoXNFZH8v1E5WZk8IQTL4UczSv379yf3Sm/NYG8JYCa
 lmIS2mZYwWUqVWQO1WGnCIQxNQ9b1Cq/ZDObgXbA848djCIG8yOVann1Aa095RbaU0YBp0YM36F
 DJur/duzb9DENaoghRQ==
X-Proofpoint-ORIG-GUID: 7h3gn3IXcSFgK9Q565M5QHzLYq7Y5FN3
X-Proofpoint-GUID: 7h3gn3IXcSFgK9Q565M5QHzLYq7Y5FN3
X-Authority-Analysis: v=2.4 cv=SNXXx+vH c=1 sm=1 tr=0 ts=6b28c40c cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=qiMJ5OqIuosrAXHajjwA:9 a=QEXdDO2ut3YA:10 a=2VI0MkxyNR6bbpdq8BZq:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAxNyBTYWx0ZWRfX8TWvaQqL+8oY
 3WwkEC7JM3JbT/DNzaaQmYIQYYat9+gIc6jNzKqTiaX4TYNhE1o118RTvIDi+6nNMAGSqXWRo1x
 vHMOUSZlObySjPbxJ8XCXMpAL1zcMrQ=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 adultscore=0 clxscore=1015 spamscore=0 priorityscore=1501
 phishscore=0 lowpriorityscore=0 impostorscore=0 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210017
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261220_221541_447807_F11E57E4 
X-CRM114-Status: GOOD (  16.92  )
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
X-Spam-Status: No, score=-7.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/21/2026 10:59 AM, Igor Velkov wrote:
> On Mon, Dec 21, 2026 at 09:15 +0530, Krishna Chaitanya Chundru wrote:
>>> Set 255, the maximum, as pcie-dw-rockchip does.
>> I would suggest to use devicetree[1] to pass this information for the platform
>> you are using seeing the issue instead of hard cording in the driver.
> A devicetree property suits a value that differs between boards. This
> one does not need to: the only cost of 255 is a longer L0s exit, the
> patch reports it, and the ASPM core keeps L0s off where it is too long.
> Do you know of a board that needs a different N_FTS?
I don't work on rockchip boards, my point is we should not hardcode the value
in the driver in this case, if you think device tree is a overkill, use driver
data to set this value, in a new controller in future, or a older controller
if you want to set a different value it should be doable.

- Krishna Chaitanya.


_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic
