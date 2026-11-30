Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 716DE606A31C
	for <linux-amlogic@archiver.kernel.org>; Mon, 30 Nov 2026 10:04:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=GLb4esIE;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=amlogic.com header.i=@amlogic.com header.a=rsa-sha256 header.s=selector1 header.b=b910UuJC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	Content-Transfer-Encoding:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:MIME-Version:In-Reply-To:From:References:Cc:To:
	Subject:Date:Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=L6BefZl5j0F3rKh0NM/k0D8iuNPE+P3PS99/A9it0+A=; b=GLb4esIENP7liKLzzNy3ZPKd2/
	oBSNLYUuqFHnE/9Yx2fYhNJCb0NIP9Ps/DsN2WUJvX+qYqwlBHku+39llSK4ktGZaG6QOJmhp/pYK
	GcpzBkl7ZsGtAcoD5QBak9UR57X4pPLR25uBC6iEggBV9x5ThaW4Kh4pEb2083IkfWESsRzwkNFQw
	IfrExKCGKyhN8m1IoiiPtwViPI3PlCXMBcqv+qtmMCz1rUKI14Vm8gpOLQB8KNEAksdoA29+hGfiz
	dejKMcyL2AUxultl3xKBx4gCBfmjWo2UG+uklIOxKWWLOD9GsoaxpHnssiKnEiYeObF02ppxg9RN+
	6Ab6aSVQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXyEs-000000042gn-3SmR;
	Mon, 30 Nov 2026 10:04:02 +0000
Received: from mail-japaneastazlp170120005.outbound.protection.outlook.com ([2a01:111:f403:c405::5] helo=TYPPR03CU001.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXyEn-000000042fl-3QIh;
	Mon, 30 Nov 2026 10:04:00 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=AshPEXvKbaBMOS512UAkMUdlm5+3QwR7gdr/9wA1v4eGdQyou0IMnWIQHgAdkOIFyt5yWKJ5n9ZEL3NecjVDlD/ePQG9UtyJ6iI9gmR1ftwM5HtisaCSI1a9L0lslRG6fh0RV6tycKsiE2Uk+5qlwBToWA/84KCdtuj5hJdr38pxAZsSZ0SyLpIhAPlrUdsjKQlEH5sySF69PxfjV9/P4rEcit/oZDAwzquhB3B0K5Es6nEoQhlkVflfi/dXMZzzf3u4fuyMfNZ/DdnNlICSRgXjjVRoGN92OGd61pe1FlEMj5AYggY/Jlsegm0wVrney6A6HRuSHclhWtOZRpkYig==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=cms3bWIP1vgr6bHIMKwi0ooHp+nc5dZu48CQYh5OIp0=;
 b=qTBq+1fgjXunw0EJnwDfF7MGRyqBzAFelY7RJpp3JXhzyaXl2sZNBaIAuMdVcTWEDs/8xGHCzP+sD+xjVE3V6Uns7M2+26dHF4GMsZpgqWJdp577ToKDv3TlXYUhzzeXLxG3ploueWt7XSXVA6lTM1Z6YckaC/Bv7vQNkbRDQ7KO7kW/YqAtoZArS6/mWyYDOoqIrPaEcakMXiVz4CDEQvrnAP30/KUIRHQ72RvOw69Mw5dzejFvVS8DW9C+c6eGt/VrM+y3ioHp1dXvc+NA6uzUEIgoOoOwIRoRT5UAUIk2UdjnYWuxCrrCbsk33l9WDb7INdOQ6QwvQNI9TC9t1Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amlogic.com; dmarc=pass action=none header.from=amlogic.com;
 dkim=pass header.d=amlogic.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amlogic.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=cms3bWIP1vgr6bHIMKwi0ooHp+nc5dZu48CQYh5OIp0=;
 b=b910UuJCdTxhqiiIz4fEDXCegtkxyucFh2WUYlS7CjituPYrVgLRU0StAVl2AgRQAAst+x7uJeqwvMp30wev8FRqLoOT3/BxM45ZT6ZLr2XChUjDUasKFTFgo/+X4UT2hvBXNQJ4bTefGN73dsEXL52mymsiWEdlQ+yGEeopGOsRi62TvyflAcMYicVwc2CDnenu0ggsN0MucAdWfsqyb6ySsHMXQ8BL+31RFm+lGHXeyV2so2sDlCmbyQTy3+2wlp2BC6mszc+XKrQC0Jiv3a5OaDMV6T+dpyGm9XdpnCPcryIGdZ6KIWGwgEdmp2ZP2jqE+EHmcsDEiuQ69Q0vKw==
Received: from TYZPR03MB6896.apcprd03.prod.outlook.com (2603:1096:400:289::14)
 by TYNPR03MB10067.apcprd03.prod.outlook.com with HTTP via P2P; Mon, 30 Nov
 2026 10:03:45 +0000
Received: from TYZPR03MB6896.apcprd03.prod.outlook.com
 ([fe80::78d4:9dee:2e32:d1e4]) by TYZPR03MB6896.apcprd03.prod.outlook.com
 ([fe80::78d4:9dee:2e32:d1e4%7]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 10:03:45 +0000
Message-ID: <7aca152a-007e-4732-8ea7-28cd743e6911@amlogic.com>
Date: Mon, 30 Nov 2026 18:03:39 +0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 4/4] pwm: meson: Add support for Amlogic S7
To: =?UTF-8?Q?Uwe_Kleine-K=C3=B6nig?= <ukleinek@kernel.org>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Heiner Kallweit <hkallweit1@gmail.com>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>,
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
 linux-pwm@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-amlogic@lists.infradead.org
References: <20260827-s6-s7-pwm-v4-0-d28a2015177d@amlogic.com>
 <20260827-s6-s7-pwm-v4-4-d28a2015177d@amlogic.com>
 <aw05vMvxlINl1pwu@monoceros>
Content-Language: en-US
From: Xianwei Zhao <xianwei.zhao@amlogic.com>
In-Reply-To: <aw05vMvxlINl1pwu@monoceros>
X-ClientProxiedBy: TP0P295CA0003.TWNP295.PROD.OUTLOOK.COM (2603:1096:910:2::9)
 To TYZPR03MB6896.apcprd03.prod.outlook.com (2603:1096:400:289::14)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: TYZPR03MB6896:EE_|TYNPR03MB10067:EE_
X-MS-PublicTrafficType: Email
client-request-id: 48809ab5-09ce-448b-a3b2-104849b708ea
request-id: 120d034e-c724-43ec-597d-08df4ec93890
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|1800799024|7416014|376014|10067099003|56012099006|261026121527099003|261021121427099003|261021123027099003|261102123227099003|261009223027099003|22082099003|18002099003|4143699003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info: B+0oFDhj/3iPhVj7IiouR7yXO31/KmCxSsZimzeHtq+J6hwWezhJwuu7pBT4TU1Is67sQWWDbLbxSdcOrxLfsgpDwPCRPkD5xt6LsepAN86Zf7r6UWFG7dvhJ3HwwhxTZ3ZC55+F83b8Stx9dGAZ3rgjId54/4p8uARndMPz93inkJklqXJlNlDeXFv3kWWCUtToBNOZOKbvXbpqr84jRStSsFBmiDOzGDX40jxa2QjXAocpOYEqfXrdoofzXFSKqmKwmQNF9TwPhdHB+vgakKkDNf2v/kDB+Io9Vdh+W0s8C+LBIFLzIDlzoXJp6hhcUHHUz5MVYLKze2Rt4ZaWTj7QVu3lxsWYMEMIMkInsquxFAvjIi2qUqsrMoJdnHNkYCHCRH3FjPDJLC6mzW8SXAX9PoBUdxUucYKzYBdMzuNO8u8cU6ZL0ApWyji81lfGAnv7L1f+TEBfbrIynxWF9TjGMQ8sQ7ynUDk2UryA+wSOm8mi/WHvhNlwrQFgKY73h/FsF9OzsDHbNCARiGION/YHAMU5MWlBcI6qtMsEu0PQKXsQnooGzYPqe6gOJujvoleT7IEbgBcisYX72G1/iYQ40BFduc3OjudV+5bedUCYwBBdg2X1kX9I3RvppJnBk4X2lznR3ixBNs9I12xWAL8wzZ0JMlQvCSeIXSIDcHw=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(7416014)(376014)(10067099003)(56012099006)(261026121527099003)(261021121427099003)(261021123027099003)(261102123227099003)(261009223027099003)(22082099003)(18002099003)(4143699003)(11063799006)(6133799003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?eU9ML1c1VzhkK1VMRjQ5ZXo5ZWdkNWVMdytscmxyeWFQWWRFMlBFc2F1NDhN?=
 =?utf-8?B?NFVJTCtyenNaQjFESDZZb25BR3lveGhNamNNaFl6cmdNMjBZRTMzZDM2YTZ1?=
 =?utf-8?B?QXRSb2ZqNEZJT3RHOExKY0I4cEszck9MemwrMW5XN29DYXVGeThYM0k3d1By?=
 =?utf-8?B?UTN4ZXU4NmtHdFUrWHB1V2RVemd4MXErMHc2cmNNNE5uczJHelJnVlhZNkg5?=
 =?utf-8?B?aE5WTDFNRVdwVC8yM0lXUUVHQjBwTnRaNjE2Y2hacEpETWxDbktjMC9rYXIv?=
 =?utf-8?B?MjYwQXBuUVJzMzA5dUloSmF2aGxFSmtaRGw5ZEtVUFlkd0dvZ3ZUdDJVRlh5?=
 =?utf-8?B?TWFsbnBUM2xvTVhqS1hFcCtUeWpxbVJrRDJYMzB6aGdkcndUbVRETzN2TWFi?=
 =?utf-8?B?bG44SEdXcnA0VFd4UFg4S0pFYkNpdWZ5N1E1WW9MVVFuekFLMm96U3dnSlRB?=
 =?utf-8?B?K1RHRmxSdVJCVHdSY1JQWk5tRS9iYkRLMHZlL1dCNjAzRlR1ZzVzalpwS21U?=
 =?utf-8?B?RnNlMS9QallzZU82UGkvdUxaaUVDbVFoOTg1S1d5a1R4blNaK3pEVHJFMHRt?=
 =?utf-8?B?VUtyQk80WCtjWjhwYlJLNUMxNS9icDRsRjRyTEdCTkFtVlZrcjJ6cFVaTndp?=
 =?utf-8?B?NG51N2Jid2kzVzlJR0pqcjRYQXJpQVBMZmZnQ09DVVovbjFHK1lRamU3UVQ3?=
 =?utf-8?B?NmViOWt5b0RPTFlvblEzVThsSTMvZ0p5WXBpRmsrdUNPbWE1ekZGNHM5Sksx?=
 =?utf-8?B?cmhZRzFyYjI0ZFhaMUFIeFBIN3JTbTVMSlFrUXZOZGJtN3NtcHhzT3h2TS9s?=
 =?utf-8?B?STRFQlZyWmxUblBlWjY1a1U3WC9PYzJUQ29sU1k3M0l3R09TK2R0ZUttaGFS?=
 =?utf-8?B?YmN2MWs2NmJpcENHeXJJM1U4akVWRlNTYzA1WVZ0VmFvTUY0eFRoUzF5RFNt?=
 =?utf-8?B?MnYxVFVNSjJxWm53QlphTUFJWGRRUjFESXBoVS9QYXE3UjhUc25OUmM2eXhK?=
 =?utf-8?B?YU9IM3pBY1loS05JMGhLeWF1S3c0azlkVDBVUlY1dnZQY3NUdkpOSFJNMVA5?=
 =?utf-8?B?UmVvZGNJN3lUazJ6ZGF4MENMMU5ZOURtMjNPT05rd25RU1o2S3JTOXhwMkp6?=
 =?utf-8?B?Y1daaTZaa1RCSjNWYmlMQzNxU2k5ZFJrY0tTaS9WVnpnSGk5OCsxckNTRkZr?=
 =?utf-8?B?TXl2NDBkR2NRbkZTbDY0NnpINk5Md0c4bHFjc3JGT25DeVJGNFBFb3VrVzdi?=
 =?utf-8?B?ZUJXY2loTWl5bjVubEtpM1BrU08vS3JBeUwyV1czaTJxWlRxZmNWRTR5R05r?=
 =?utf-8?B?Zk9NOGtxMlhDZ1E2ODgzRFhtOFI1d1FWYnloazdMdWJRcFYxYUUyZXFOaU9K?=
 =?utf-8?B?eVBpTEhQQ1VRbkR6TGJqR2FlUlZEeVVybjVTWFgrQTFySWEwWUszdkxRazRq?=
 =?utf-8?B?NkFsdllJS2Y1ZGR2eUpFYmt5MnUvSW9sZkdBSHFCd3h0SVEydXROemkrYVlz?=
 =?utf-8?B?VFY0czhPMkVwdEtKWWoreG9KbDJQU3l4WEFhK1FtOUhPT1NsdlVXWis5MGRU?=
 =?utf-8?B?N3BrTm1hampZV29SNnc4MVZDckFzRWJqYS9lcmcyWHZhMlF5NWgrZXBzR2Q0?=
 =?utf-8?B?TjRGQTBlR1hCTEZhT1pEWWd5ZGd3Z1JHUFcxQ0hLRVdrT2dUMEFQT1llUWdB?=
 =?utf-8?B?eit0L25OYzQyTmtIQzh3SUVoeUdRRFI0aXR5QWU2RjcvVHpTeFhpOFRCSi8x?=
 =?utf-8?B?QU9xT2NyZFBqRTVyblRWQXFWUVIyc3FKZXlsQmllSUI1UWY0WkloTUo5YjB0?=
 =?utf-8?B?TjkxR1N5anpHRnZFNVRQbE41dUtlblJNRGM4elY0YnNIYVBQd3JMd3BiTCtm?=
 =?utf-8?B?UnozTzFHL2w1eG94eW4yNjRKbTZvbUpVMmErV1VGRGhyejYvTDFPSDlXSjRD?=
 =?utf-8?B?Umd1ZXBwbEFFWWlzeVpHOWdkdFJUbU4rVllrTmhNME5GYUp2azRJNStYWGhY?=
 =?utf-8?B?QVd3UlhaUVYwSWZubzE1aHlTRWJHUnVnZ1ZHNElXMCt0c3UxdGtxeXpIQmZJ?=
 =?utf-8?B?OHdBWS95NnJzRS9Vc2s4RGJsbDVpTEN6OExhVXBIdktUU1BTdHFvV1BYMEFv?=
 =?utf-8?B?U0NvSDJMTnljWlhXVkczaFFKdi9oQS9QMnViODl0RTl3SUprbmttdlJwWU1R?=
 =?utf-8?B?S0FuekViTGx2UTROWDIvU3lld3h4T1hMRVZ2U0VZc1NzRjliekh4cFpXVGtW?=
 =?utf-8?B?TEJUQUNXeUdLcWxnR0c4N1M3c0dQYnpIdzRyNkNJbkVjVDMwZ0YyTEd1c2dT?=
 =?utf-8?B?Q2lMc2hyT3h5VGgwclovbldOZXc5N2FqUkVSNGNBSHAxN0I2UHJTZz09?=
X-OriginatorOrg: amlogic.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 120d034e-c724-43ec-597d-08df4ec93890
X-MS-Exchange-CrossTenant-AuthSource: TYZPR03MB6896.apcprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 10:03:45.5665
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 0df2add9-25ca-4b3a-acb4-c99ddf0b1114
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: IXoOn4WQIUbC3ptP05ba0ZvHZdJC5FcgNgHJUS3goKa9z+ABQM5A3Al6EmMs+mL8OHPnaEDcjpHRoN5xDN5VFVTnPsSP/1mT2wVRbpX2KNw=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYNPR03MB10067
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_020357_861393_F9B39889 
X-CRM114-Status: GOOD (  20.49  )
X-Spam-Score: -2.1 (--)
X-BeenThere: linux-amlogic@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-amlogic.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-amlogic/>
List-Post: <mailto:linux-amlogic@lists.infradead.org>
List-Help: <mailto:linux-amlogic-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-amlogic>,
 <mailto:linux-amlogic-request@lists.infradead.org?subject=subscribe>
Content-Transfer-Encoding: base64
Content-Type: text/plain; charset="utf-8"; Format="flowed"
Sender: "linux-amlogic" <linux-amlogic-bounces@lists.infradead.org>
X-Spam-Status: No, score=-15.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGkgVXdlLAogICAgVGhhbmtzIGZvciB5b3VyIHJldmlldy4KCk9uIDIwMjYvMTEvMzAgMTY6NTcs
IFV3ZSBLbGVpbmUtS8O2bmlnIHdyb3RlOgo+IE9uIFRodSwgQXVnIDI3LCAyMDI2IGF0IDA4OjQw
OjEzQU0gKzAwMDAsIFhpYW53ZWkgWmhhbyB2aWEgQjQgUmVsYXkgd3JvdGU6Cj4+IEZyb206IFhp
YW53ZWkgWmhhbzx4aWFud2VpLnpoYW9AYW1sb2dpYy5jb20+Cj4+Cj4+IEFkZCBzdXBwb3J0IGZv
ciBBbWxvZ2ljIFM3IFBXTS4gQW1sb2dpYyBTNyBkaWZmZXJlbnQgZnJvbSB0aGUgcHJldmlvdXMK
Pj4gU29DcywgYSBjb250cm9sbGVyIGluY2x1ZGVzIG9uZSBwd20sIGF0IHRoZSBzYW1lIHRpbWUs
dGhlIGNvbnRyb2xsZXIgaGFzCj4+IG9ubHkgb25lIGlucHV0IGNsb2NrIHNvdXJjZS4KPiBuaXRw
aWNrOiBzLywvLCAvCj4KCldpbGwgZG8uCgo+PiBBbHNvIHVzZSB0aGUga2VybmVsIGNvZGluZyBz
dHlsZSBmb3IgdGhlIGVtcHR5IG9mX2RldmljZV9pZCB0ZXJtaW5hdG9yLgo+Pgo+PiBTaWduZWQt
b2ZmLWJ5OiBYaWFud2VpIFpoYW88eGlhbndlaS56aGFvQGFtbG9naWMuY29tPgo+PiAtLS0KPj4g
ICBkcml2ZXJzL3B3bS9wd20tbWVzb24uYyB8IDEzICsrKysrKysrKysrKy0KPj4gICAxIGZpbGUg
Y2hhbmdlZCwgMTIgaW5zZXJ0aW9ucygrKSwgMSBkZWxldGlvbigtKQo+Pgo+PiBkaWZmIC0tZ2l0
IGEvZHJpdmVycy9wd20vcHdtLW1lc29uLmMgYi9kcml2ZXJzL3B3bS9wd20tbWVzb24uYwo+PiBp
bmRleCA2ZjE1MTQ2NGQ3Y2MuLjJkYTk1ODIzMTcxOSAxMDA2NDQKPj4gLS0tIGEvZHJpdmVycy9w
d20vcHdtLW1lc29uLmMKPj4gKysrIGIvZHJpdmVycy9wd20vcHdtLW1lc29uLmMKPj4gQEAgLTU5
NSw2ICs1OTUsMTMgQEAgc3RhdGljIGNvbnN0IHN0cnVjdCBtZXNvbl9wd21fZGF0YSBwd21fczRf
ZGF0YSA9IHsKPj4gICAJLm5wd20gPSAyLAo+PiAgIH07Cj4+ICAgCj4+ICtzdGF0aWMgY29uc3Qg
c3RydWN0IG1lc29uX3B3bV9kYXRhIHB3bV9zN19kYXRhID0gewo+PiArCS5jaGFubmVsc19pbml0
ID0gbWVzb25fcHdtX2luaXRfY2hhbm5lbHNfcGVyX2NoYW5uZWxfY2xrLAo+PiArCS5oYXNfY29u
c3RhbnQgPSB0cnVlLAo+PiArCS5oYXNfcG9sYXJpdHkgPSB0cnVlLAo+PiArCS5ucHdtID0gMSwK
Pj4gK307Cj4+ICsKPj4gICBzdGF0aWMgY29uc3Qgc3RydWN0IG9mX2RldmljZV9pZCBtZXNvbl9w
d21fbWF0Y2hlc1tdID0gewo+PiAgIAl7Cj4+ICAgCQkuY29tcGF0aWJsZSA9ICJhbWxvZ2ljLG1l
c29uOC1wd20tdjIiLAo+PiBAQCAtNjQ1LDcgKzY1MiwxMSBAQCBzdGF0aWMgY29uc3Qgc3RydWN0
IG9mX2RldmljZV9pZCBtZXNvbl9wd21fbWF0Y2hlc1tdID0gewo+PiAgIAkJLmNvbXBhdGlibGUg
PSAiYW1sb2dpYyxtZXNvbi1zNC1wd20iLAo+PiAgIAkJLmRhdGEgPSAmcHdtX3M0X2RhdGEKPj4g
ICAJfSwKPj4gLQl7fSwKPj4gKwl7Cj4+ICsJCS5jb21wYXRpYmxlID0gImFtbG9naWMsczctcHdt
IiwKPj4gKwkJLmRhdGEgPSAmcHdtX3M3X2RhdGEKPiBNaXNzaW5nICwgYWZ0ZXIgdGhlIGFzc2ln
bm1lbnQgdG8gLmRhdGEsIGJ1dCB0aGF0IGlzIGEgcHJlLWV4aXN0aW5nCj4gaW5jb25zaXN0ZW5j
eS4gSWYgeW91IHdhbnQgYWRkcmVzcyBpdCBpbiBhIHNlcGFyYXRlIHBhdGNoIHRvZ2V0aGVyIHdp
dGgKPiBjb25zaXN0ZW50bHkgdXNpbmcgYH0sIHtgIChvciBpZiB5b3UgcHJlZmVyIGB9LFxuXHR7
YCkgYmV0d2VlbiB0aGUKPiBlbnRyaWVzLgo+IApJIHdpbGwgc2VuZCBhIHNlcGFyYXRlIHBhdGNo
IHRvIGFkZHJlc3MgdGhpcyBsYXRlci4gRm9yIG5vdywgSSdkIHByZWZlciAKdG8ga2VlcCBpdCBj
b25zaXN0ZW50IHdpdGggdGhlIGV4aXN0aW5nIGNvZGUuCgo+PiArCX0sCj4+ICsJeyB9Cj4gRnVy
dGhlciBhYm92ZSB0aGVyZSBpcyBhIG5vdGU6Cj4gCj4gICAgICAgICAgLyogVGhlIGZvbGxvd2lu
ZyBjb21wYXRpYmxlcyBhcmUgb2Jzb2xldGUgKi8KPiAKPiBJIGd1ZXNzIHRoYXQgZG9lc24ndCBh
cHBseSB0byB0aGlzIG5ldyBjb21wYXRpYmxlIGFuZCB0aHVzIGl0IHNob3VsZAo+IGJldHRlciBi
ZSBhZGRlZCBhYm92ZSB0aGF0IGNvbW1lbnQuCj4gCgpXaWxsIGRvLgoKPiBCZXN0IHJlZ2FyZHMK
PiBVd2UKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCmxp
bnV4LWFtbG9naWMgbWFpbGluZyBsaXN0CmxpbnV4LWFtbG9naWNAbGlzdHMuaW5mcmFkZWFkLm9y
ZwpodHRwOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LWFtbG9n
aWMK
